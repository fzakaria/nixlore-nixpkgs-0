From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Tue, 01 Sep 2026 20:47:04 +0000
Message-ID: <550046.rc3908294241@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.f0833b4942c1@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.f0833b4942c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3908294241
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight/package.nix b/pkgs/by-name/gr/greenlight/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    ln -sf /tmp $out/share/greenlight/tmp
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    inherit (finalAttrs) rubyEnv;
> +    inherit (nixosTests) greenlight;

```suggestion
    tests = { inherit (nixosTests) greenlight; };
```
