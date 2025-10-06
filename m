From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.polaris-mqtt: init at 1.0.10
Date: Mon, 06 Oct 2025 22:49:19 +0000
Message-ID: <449205.rc2408907395@nixpkgs.nixlore.dev>
In-Reply-To: <449205.patch.f9db11fac23c@nixpkgs.nixlore.dev>
References: <449205@nixpkgs.nixlore.dev> <449205.patch.f9db11fac23c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449205#discussion_r2408907395
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/polaris-mqtt/default.nix b/pkgs/servers/home-assistant/custom-components/polaris-mqtt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-GxNGZISV/YjMLH2hpoyuyKGvRDiZ3ejI2eJ7o00dqK8=";
> +  };
> +
> +  meta = {
> +    description = "Polaris IQ Home devices integration to Home Assistant";
> +    homepage = "https://github.com/samoswall/polaris-mqtt";
> +    license = lib.licenses.gpl3;

That license is deprecated.
