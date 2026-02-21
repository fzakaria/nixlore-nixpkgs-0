From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ibind: init at 0.1.22
Date: Sat, 21 Feb 2026 00:12:19 +0000
Message-ID: <492576.rc2835561050@nixpkgs.nixlore.dev>
In-Reply-To: <492576.patch.017e3f6b38ca@nixpkgs.nixlore.dev>
References: <492576@nixpkgs.nixlore.dev> <492576.patch.017e3f6b38ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492576#discussion_r2835561050
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibind/default.nix b/pkgs/development/python-modules/ibind/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  pycryptodome,
> +  requests,
> +  urllib3,
> +  websocket-client,
> +}:
> +
> +buildPythonPackage rec {

consider using finalAttrs if you prefer but definitely not required
