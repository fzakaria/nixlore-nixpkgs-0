From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slixmpp-omemo: init at 2.1.0
Date: Sun, 22 Mar 2026 05:31:51 +0000
Message-ID: <501897.rc2971059791@nixpkgs.nixlore.dev>
In-Reply-To: <501897.patch.8237393b9276@nixpkgs.nixlore.dev>
References: <501897@nixpkgs.nixlore.dev> <501897.patch.8237393b9276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501897#discussion_r2971059791
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slixmpp-omemo/default.nix b/pkgs/development/python-modules/slixmpp-omemo/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "2.1.0";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    pname = "slixmpp_omemo";
> +    inherit (finalAttrs) version;
> +    hash = "sha256-YCtWZzQi7Zz7tit3tVOiVcsBS210/019N9vW2/m6WVk=";
> +  };

any reason you're not using the github release? https://github.com/Syndace/slixmpp-omemo/tags just curious
