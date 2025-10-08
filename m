From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydo: init at 0.17.0
Date: Wed, 08 Oct 2025 04:27:20 +0000
Message-ID: <449765.rc2412466972@nixpkgs.nixlore.dev>
In-Reply-To: <449765.rc2412466152@nixpkgs.nixlore.dev>
References: <449765@nixpkgs.nixlore.dev> <449765.rc2412466152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449765#discussion_r2412466972
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydo/default.nix b/pkgs/development/python-modules/pydo/default.nix

So, fun fact, `buildPythonPackage` does not support the `finalAttrs` pattern.
