From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.octopus_energy: init at 16.0.2
Date: Wed, 13 Aug 2025 22:52:55 +0000
Message-ID: <433511.rc2274806935@nixpkgs.nixlore.dev>
In-Reply-To: <433511.patch.05aa542b17ec@nixpkgs.nixlore.dev>
References: <433511@nixpkgs.nixlore.dev> <433511.patch.05aa542b17ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433511#discussion_r2274806935
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix b/pkgs/servers/home-assistant/custom-components/octopus_energy/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  owner = "BottlecapDave";
> +  domain = "octopus_energy";
> +  version = "16.0.2";
> +
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = "HomeAssistant-OctopusEnergy";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

tag is basically `rev = "refs/tags/v${version}", but you only need to pass the tag name.
