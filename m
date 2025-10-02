From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow-state: init at 1.0.3
Date: Thu, 02 Oct 2025 21:55:57 +0000
Message-ID: <448005.rc2400181931@nixpkgs.nixlore.dev>
In-Reply-To: <448005.patch.6fb516bb8dba@nixpkgs.nixlore.dev>
References: <448005@nixpkgs.nixlore.dev> <448005.patch.6fb516bb8dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448005#discussion_r2400181931
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-state/package.nix b/pkgs/by-name/fl/flow-state/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  cargoHash = "sha256-IY4Kd43zLIGRjQbkeZddl6ayRv997HuSKV1DKI8Z6BY=";
> +
> +  meta = with lib; {
> +    description = "A terminal-based habit tracker designed for neurodivergent users";
> +    mainProgram = "flow_state";
> +    homepage = "https://github.com/Stan-breaks/flow_state";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
From https://github.com/NixOS/nixpkgs/issues/304000
`gpl3` is deprecated in favor of `gpl3Only` and `gpl3Plus`

I'm not a lawyer nor an expert, but I think it's `gpl3Plus` and not `gpl3Only`, since the license contains: "`either version 3 of the License, or
    (at your option) any later version`"
