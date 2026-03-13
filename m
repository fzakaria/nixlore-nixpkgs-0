From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components.openplantbook: ini at 1.3.2; home-assistant-custom-components.plant: init at 2026.2.1; home-assistant-custom-lovelace-modules.flower-card: init at 2026.2.0
Date: Fri, 13 Mar 2026 23:56:38 +0000
Message-ID: <498684.rc2934267913@nixpkgs.nixlore.dev>
In-Reply-To: <498684.patch.c26f7ab07798@nixpkgs.nixlore.dev>
References: <498684@nixpkgs.nixlore.dev> <498684.patch.c26f7ab07798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498684#discussion_r2934267913
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-timeseries/default.nix b/pkgs/development/python-modules/json-timeseries/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "json-timeseries";
> +  version = "0.1.7";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "slaxor505";
> +    repo = "json-timeseries-py";
> +    rev = "d5a4f6307ce38f790c2594c3eae0f64bbc7c353e";

Did you ask upstream for tags?
