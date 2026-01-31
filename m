From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys-slang: init at 0-unstable-2025-12-15
Date: Sat, 31 Jan 2026 22:28:18 +0000
Message-ID: <472800.rc2750124149@nixpkgs.nixlore.dev>
In-Reply-To: <472800.rc2679526974@nixpkgs.nixlore.dev>
References: <472800@nixpkgs.nixlore.dev> <472800.rc2679526974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472800#discussion_r2750124149
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys-slang/package.nix b/pkgs/by-name/yo/yosys-slang/package.nix

I suggest setting "SLANG_REVISION=unknown" for now. The only purpose of the version variables is to print the version to the user if they ask. In theory one can always find what the submodule version was from the yosys-slang revision.
