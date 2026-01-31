From: "lucg" <lucg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys-slang: init at 0-unstable-2025-12-15
Date: Sat, 31 Jan 2026 22:16:12 +0000
Message-ID: <472800.rc2750114500@nixpkgs.nixlore.dev>
In-Reply-To: <472800.rc2679526974@nixpkgs.nixlore.dev>
References: <472800@nixpkgs.nixlore.dev> <472800.rc2679526974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472800#discussion_r2750114500
X-GitHub-Login: lucg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys-slang/package.nix b/pkgs/by-name/yo/yosys-slang/package.nix

@Emin017 I removed the `leaveDotGit = true` and set the `YOSYS_SLANG_REVISION` directly from the `yosys-slang` revision that we choose to fetch from GitHub.

However, the `SLANG_REVISION` would need to be determined based on the submodule, which I don't think I can get access to. @povik any ideas how we can get around this?

https://github.com/povik/yosys-slang/blob/64b44616a3798f07453b14ea03e4ac8a16b77313/src/CMakeLists.txt#L4-L5
