From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: stdenv manpages aren't available on devshells
Date: Thu, 27 Nov 2025 20:09:43 +0000
Message-ID: <456879.c3587170429@nixpkgs.nixlore.dev>
In-Reply-To: <456879@nixpkgs.nixlore.dev>
References: <456879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456879#issuecomment-3587170429
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They were removed in https://github.com/NixOS/nixpkgs/commit/8ddfc53f2ae1d102786c72cbca09b9b3eeefac8e to reduce the number of packages (particularly Python packages) that are part of the Darwin bootstrap.

The cctools man pages are almost entirely from LLVM. If you need them in your dev shell, add `llvmPackages.llvm-manpages` to your dev shell’s packages.
