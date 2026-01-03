From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages may fail to compile with GCC 15
Date: Sat, 03 Jan 2026 17:54:49 +0000
Message-ID: <475479.c3707240383@nixpkgs.nixlore.dev>
In-Reply-To: <475479@nixpkgs.nixlore.dev>
References: <475479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475479#issuecomment-3707240383
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gcc.gnu.org/gcc-15/changes.html

Ideally the patches are sent upstream so that nixpkgs doesn't have to carry them. Nixpkgs doesn't _want_ to carry extra patches for many reasons- it's just a stopgap measure until upstream updates accordingly. But nixpkgs is also not going to make package upgrades opt-in, that's not sustainable and won't actually result in the packages getting fixed.
