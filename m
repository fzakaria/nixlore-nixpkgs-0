From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbom2dot: Remove meta.mainProgram override; sbom4files: Set meta.mainProgram in python3Packages.sbom4files instead
Date: Thu, 18 Dec 2025 16:10:49 +0000
Message-ID: <471631.rc2631697412@nixpkgs.nixlore.dev>
In-Reply-To: <471631.rc2631665697@nixpkgs.nixlore.dev>
References: <471631@nixpkgs.nixlore.dev> <471631.rc2631665697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471631#discussion_r2631697412
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbom2dot/package.nix b/pkgs/by-name/sb/sbom2dot/package.nix

mainProgram already set in python3Packages.sbom2dot in https://github.com/NixOS/nixpkgs/blob/d41c369e45f576f75373eed73c1212f367c5b8c8/pkgs/development/python-modules/sbom2dot/default.nix#L38
