From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] horizon: init at 0.2.87 & 2026-12-07
Date: Fri, 30 Oct 2026 16:40:10 +0000
Message-ID: <580999.rc4426064207@nixpkgs.nixlore.dev>
In-Reply-To: <580999.r5715522936@nixpkgs.nixlore.dev>
References: <580999@nixpkgs.nixlore.dev> <580999.r5715522936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580999#discussion_r4426064207
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030164010.6qH1bMnv9zF-0xlPSTZOVe9A_-wLaQ6ibz1Nin7h2GA@z>

> diff --git a/pkgs/by-name/ho/horizon-launcher/package.nix b/pkgs/by-name/ho/horizon-launcher/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      downloads Horizon nightlies, prepares game resources from your own legally
> +      obtained copy of Minecraft, and starts the client.
> +
> +      Not an official Minecraft product. Not approved by or associated with
> +      Mojang or Microsoft. Horizon contains no Minecraft code, assets or data.
> +    '';
> +    homepage = "https://playhorizon.dev";
> +    changelog = "https://github.com/horizon-rust/horizon/releases/tag/launcher%400.2.28";

nit: don't hardcode the changelog if possible
