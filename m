From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-lovelace-modules.kiosk-mode: init at 10.0.1
Date: Wed, 25 Feb 2026 22:02:22 +0000
Message-ID: <494146.rc2855738034@nixpkgs.nixlore.dev>
In-Reply-To: <494146.patch.1cd129ecaefd@nixpkgs.nixlore.dev>
References: <494146@nixpkgs.nixlore.dev> <494146.patch.1cd129ecaefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494146#discussion_r2855738034
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    repo = "kiosk-mode";
> +    tag = "v${version}";
> +    hash = "sha256-y8ck4Y8tmZkUv35n78u+PRc+i6wF6iuhYbQJ7wQPVqE=";
> +  };
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit pname version src;
> +    fetcherVersion = 1;

Use fetcherVersion = 3 for better reproducibility
