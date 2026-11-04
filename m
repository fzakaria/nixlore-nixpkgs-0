From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.hcl_lighting: init at 0.9.3
Date: Wed, 04 Nov 2026 14:09:29 +0000
Message-ID: <582908.rc4468554593@nixpkgs.nixlore.dev>
In-Reply-To: <582908.patch.0a999c5a70c2@nixpkgs.nixlore.dev>
References: <582908@nixpkgs.nixlore.dev> <582908.patch.0a999c5a70c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582908#discussion_r4468554593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/hcl_lighting/package.nix b/pkgs/servers/home-assistant/custom-components/hcl_lighting/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = "ha_hcl";
> +    tag = "v${version}";
> +    hash = "sha256-u7nFyKZI/i/ChRDHU7Pa2bwuRuZffLm1vi+pkP0lYuw=";
> +  };
> +
> +  # The test suite needs pytest-homeassistant-custom-component plus Node.js and

we have that pytest plugin, we have nodejs and can we skip the chromium required tests?
