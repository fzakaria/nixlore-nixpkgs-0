From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: retain gcroots while qemu is running
Date: Tue, 06 Oct 2026 16:13:14 +0000
Message-ID: <440579.r5431387392@nixpkgs.nixlore.dev>
In-Reply-To: <440579@nixpkgs.nixlore.dev>
References: <440579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440579#pullrequestreview-5431387392
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to get this straight, the trick we're depending on here is that GC reads the env vars of running processes?
