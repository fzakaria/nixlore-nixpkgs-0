From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.solarman: init at 1.5.1
Date: Tue, 22 Jul 2025 16:48:44 +0000
Message-ID: <427419.rc2223211267@nixpkgs.nixlore.dev>
In-Reply-To: <427419.patch.41b5af93f132@nixpkgs.nixlore.dev>
References: <427419@nixpkgs.nixlore.dev> <427419.patch.41b5af93f132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427419#discussion_r2223211267
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/solarman/package.nix b/pkgs/servers/home-assistant/custom-components/solarman/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  dependencies = [
> +    pysolarmanv5
> +    pyyaml
> +  ];
> +
> +  meta = {

https://github.com/StephanJoubert/home_assistant_solarman/releases/tag/1.5.1
