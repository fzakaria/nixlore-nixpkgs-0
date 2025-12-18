From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbom2dot: Remove meta.mainProgram override; sbom4files: Set meta.mainProgram in python3Packages.sbom4files instead
Date: Thu, 18 Dec 2025 16:15:56 +0000
Message-ID: <471631.rc2631714555@nixpkgs.nixlore.dev>
In-Reply-To: <471631.rc2631665697@nixpkgs.nixlore.dev>
References: <471631@nixpkgs.nixlore.dev> <471631.rc2631665697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471631#discussion_r2631714555
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sbom2dot/package.nix b/pkgs/by-name/sb/sbom2dot/package.nix

Aaah, I misread thinking it was `"sbom4files"`. And the python package's `mainProgram` was null?
