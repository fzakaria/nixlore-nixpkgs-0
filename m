From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.poise: init at 0.196.2
Date: Fri, 06 Nov 2026 14:18:15 +0000
Message-ID: <582909.rc4493369357@nixpkgs.nixlore.dev>
In-Reply-To: <582909.rc4468569091@nixpkgs.nixlore.dev>
References: <582909@nixpkgs.nixlore.dev> <582909.rc4468569091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582909#discussion_r4493369357
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/poise/package.nix b/pkgs/servers/home-assistant/custom-components/poise/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = "poise-thermostat";
> +    tag = "v${version}";
> +    hash = "sha256-DTHuUDxcbiKEbYlJYuy3+C/b5JHaLTaDXcb/Fwxo7F8=";
> +  };
> +
> +  # The test suite needs pytest-homeassistant-custom-component and a built

Resolved by switching the hook, see above.
