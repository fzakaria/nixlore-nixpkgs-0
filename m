From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] galene-stt: init at 0.4; nixos/galene-stt: init
Date: Tue, 10 Nov 2026 15:19:04 +0000
Message-ID: <583596.rc4526693540@nixpkgs.nixlore.dev>
In-Reply-To: <583596.patch.b22b9de32691@nixpkgs.nixlore.dev>
References: <583596@nixpkgs.nixlore.dev> <583596.patch.b22b9de32691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583596#discussion_r4526693540
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/galene-stt/package.nix b/pkgs/by-name/ga/galene-stt/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  meta = {
> +    description = "Speech-to-text support for Galene";
> +    homepage = "https://github.com/jech/galene-stt";
> +    changelog = "https://github.com/jech/galene-stt/blob/${finalAttrs.src.rev}/CHANGES";
> +    license = lib.licenses.mit;
> +    teams = with lib.teams; [ ngi ];
> +    inherit (galene.meta) maintainers;

```suggestion
    inherit (galene.meta) maintainers teams;
```
