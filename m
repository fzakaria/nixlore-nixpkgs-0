From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Sun, 14 Sep 2025 19:48:08 +0000
Message-ID: <440052.rc2347539583@nixpkgs.nixlore.dev>
In-Reply-To: <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.patch.1b215da7507f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2347539583
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/executable.nix b/pkgs/by-name/co/concourse/executable.nix
> @@ -0,0 +1,96 @@
> [...]
> +      mkdir -p $out
> +      cp -r web/public $out
> +      runHook postInstall
> +    '';
> +  });
> +in
> +
> +buildGoModule rec {

```suggestion
buildGoModule {
```
