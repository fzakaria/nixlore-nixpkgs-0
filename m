From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc / ld.so assertion failures on i686 relocations
Date: Sun, 02 Nov 2025 02:01:12 +0000
Message-ID: <457670.c3477143374@nixpkgs.nixlore.dev>
In-Reply-To: <457670@nixpkgs.nixlore.dev>
References: <457670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457670#issuecomment-3477143374
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that this will be fixed by #452087 once it hits `master`, since bumping the Python version to that locally fixes the issue. At this point in time it is unclear if the Python bug was responsible for some kind of miscompilation in `glibc` or if there is a direct relation between Python and `pahole`.
