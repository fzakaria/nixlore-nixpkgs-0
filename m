From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] non-mixer-xt, non-timeline-xt: init at 2.0.15, 2.0.9
Date: Mon, 19 Oct 2026 20:10:11 +0000
Message-ID: <573844.rc4318336434@nixpkgs.nixlore.dev>
In-Reply-To: <573844.patch.f6706e1fa41f@nixpkgs.nixlore.dev>
References: <573844@nixpkgs.nixlore.dev> <573844.patch.f6706e1fa41f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573844#discussion_r4318336434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/non-mixer-xt/package.nix b/pkgs/by-name/no/non-mixer-xt/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    [[ "$output" == *"Non-Mixer-XT ${finalAttrs.version}"* ]]
> +    touch $out
> +  '';
> +
> +  meta = {
> +    description = "Modular JACK audio mixer with extended LV2, CLAP, VST(2) support (reboot of Non-Mixer)";
> +    homepage = "https://github.com/Stazed/non-mixer-xt";
> +    changelog = "https://github.com/Stazed/non-mixer-xt/releases/tag/2.0.15";

substitute the version number like below
