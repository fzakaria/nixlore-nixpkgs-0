From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] curl: backport performance patch
Date: Tue, 23 Jun 2026 22:57:17 +0000
Message-ID: <525953.c4784185398@nixpkgs.nixlore.dev>
In-Reply-To: <525953@nixpkgs.nixlore.dev>
References: <525953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525953#issuecomment-4784185398
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, it was not obvious that this would cause breakage and "small" bugfixes like what the patch intends to do are well within what is acceptable for backports.

I think the most critical error here was that the patch landed in stable via staging-next-26.05 before staging-next landed it to master. We need some safeguards around this and I can't think of any satisfactory "easy" solution to this problem..
