From: "FawazTirmizi" <FawazTirmizi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_lattice-diamond_3.10_=E2=86=92_3.14?=
Date: Thu, 30 Oct 2025 18:49:47 +0000
Message-ID: <452007.c3469577115@nixpkgs.nixlore.dev>
In-Reply-To: <452007@nixpkgs.nixlore.dev>
References: <452007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452007#issuecomment-3469577115
X-GitHub-Login: FawazTirmizi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a patch which, from my testing, packages the latest version; I can open a PR if this looks good.

[0001-pkgs-Update-lattice-diamond-to-3.14.patch](https://github.com/user-attachments/files/23243174/0001-pkgs-Update-lattice-diamond-to-3.14.patch)

In the process, I noticed that there are a number of other programs which Diamond spins up (in my case it was the IP builder) that were not being patched properly. So I have another work-in-progress patch which begins the process of fixing all of those up, and also swaps to `autoPatchelf`. If someone else wants to use it as a starting ground for fixing it all up they are welcome to do so; I do not know if I will get around to it.

[0002-WIP-pkgs-Fix-up-deps-for-lattice-diamond.patch](https://github.com/user-attachments/files/23243175/0002-WIP-pkgs-Fix-up-deps-for-lattice-diamond.patch)

Dev branch is `dev/fawaz/diamond-314` on [my fork](https://github.com/FawazTirmizi/nixpkgs)
