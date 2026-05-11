From: "Skullman-G" <Skullman-G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubal: init at 0.7.2
Date: Mon, 11 May 2026 13:45:58 +0000
Message-ID: <518335.c4421287396@nixpkgs.nixlore.dev>
In-Reply-To: <518335@nixpkgs.nixlore.dev>
References: <518335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518335#issuecomment-4421287396
X-GitHub-Login: Skullman-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently getting a hash-missmatch.
> 
> ```shell
> error: Cannot build '/nix/store/f5fls8k5zp8vld1291hsa47kv2am5ivx-yubal-0.7.2.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/s2r7i2fn20iccp7hs29s1mlza47k10v7-yubal-0.7.2
> error: Cannot build '/nix/store/arnpajy6p89chp64k0ljq42gz1jnhqh9-review-shell.drv'.
>        Reason: 1 dependency failed.
>        Output paths:
>          /nix/store/m2zxn03ds5al2n4qmvg0359jn42h7r79-review-shell
> ┏━ 5 Errors: 
> ┃ error: Cannot build '/nix/store/arnpajy6p89chp64k0ljq42gz1jnhqh9-review-shell.drv'.
> ┃        Reason: 1 dependency failed.
> ┃        Output paths:
> ┃          /nix/store/m2zxn03ds5al2n4qmvg0359jn42h7r79-review-shell
> ┃ error: Cannot build '/nix/store/f5fls8k5zp8vld1291hsa47kv2am5ivx-yubal-0.7.2.drv'.
> ┃        Reason: 1 dependency failed.
> ┃        Output paths:
> ┃          /nix/store/s2r7i2fn20iccp7hs29s1mlza47k10v7-yubal-0.7.2
> ┃ error: Build failed due to failed dependency
> ┃ error: Cannot build '/nix/store/a6gls1xwgwmdbmks09z8vava2drlkx73-yubal-web-0.7.2.drv'.
> ┃        Reason: 1 dependency failed.
> ┃        Output paths:
> ┃          /nix/store/2yicp6qaqc1nw3049kfrisdys962bqp3-yubal-web-0.7.2
> ┃ error: hash mismatch in fixed-output derivation '/nix/store/wcyjsf6h8cm5arx8id5ca69v221bmq07-yub…
> ┃          specified: sha256-UxKGFOtlQuoFSG/yDCpzdD0KudaqUAYQMg4EocxHl2M=
> ┃             got:    sha256-4j8V+qQywVFp5AfalAFHmdZTczvN+hFX8Kb/5m90aNA=
> ```

Ah I see.
I tested  another version of the package first. Then I changed the version of the repo, but not the hash of the generated node modules.
I should have fixed the missmatch now.
