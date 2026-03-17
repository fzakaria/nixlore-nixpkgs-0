From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components.openplantbook: ini at 1.3.2; home-assistant-custom-components.plant: init at 2026.2.1; home-assistant-custom-lovelace-modules.flower-card: init at 2026.2.0
Date: Tue, 17 Mar 2026 19:08:07 +0000
Message-ID: <498684.rc2948976403@nixpkgs.nixlore.dev>
In-Reply-To: <498684.rc2934267913@nixpkgs.nixlore.dev>
References: <498684@nixpkgs.nixlore.dev> <498684.rc2934267913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498684#discussion_r2948976403
X-GitHub-Login: SuperSandro2000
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

did now https://github.com/slaxor505/json-timeseries-py/issues/2
