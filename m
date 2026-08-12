From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ioquake3: fix riscv cross-compiation
Date: Wed, 12 Aug 2026 07:50:32 +0000
Message-ID: <550737.c5263880023@nixpkgs.nixlore.dev>
In-Reply-To: <550737@nixpkgs.nixlore.dev>
References: <550737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550737#issuecomment-5263880023
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least from the code reading I did, that checks out, mumble is only integrated via mumble link, so this should be removable. I'll investigate later why the build fails, but we may need the other pull request first that switches to cmake to get this working.
