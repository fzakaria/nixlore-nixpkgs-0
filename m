From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.joblib: 1.5.3 -> 1.6.0
Date: Mon, 16 Nov 2026 13:53:13 +0000
Message-ID: <588941.rc4586594393@nixpkgs.nixlore.dev>
In-Reply-To: <588941.patch.0135387f4a67@nixpkgs.nixlore.dev>
References: <588941@nixpkgs.nixlore.dev> <588941.patch.0135387f4a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588941#discussion_r4586594393
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix

Should be combined with `dependencies`. `dependencies` and `build-system` instead of `nativeBuildInputs` are current.
