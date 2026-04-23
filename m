From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guitarix-vst: init at 0.5
Date: Thu, 23 Apr 2026 23:06:49 +0000
Message-ID: <512511.rc3134447565@nixpkgs.nixlore.dev>
In-Reply-To: <512511.patch.5d116eb686e5@nixpkgs.nixlore.dev>
References: <512511@nixpkgs.nixlore.dev> <512511.patch.5d116eb686e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512511#discussion_r3134447565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guitarix-vst/package.nix b/pkgs/by-name/gu/guitarix-vst/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    lilv
> +    libsndfile
> +  ];
> +
> +  installFlags = [ "JUCE_VST3DESTDIR=${placeholder "out"}/lib/vst3" ];
> +
> +  meta = {
> +    description = "A versatile (guitar) amplifier VST3 plugin";

```suggestion
    description = "Versatile (guitar) amplifier VST3 plugin";
```
