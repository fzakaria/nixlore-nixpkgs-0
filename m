From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dettato: init at 2.0.0
Date: Sat, 21 Nov 2026 21:41:35 +0000
Message-ID: <591270.rc4655129781@nixpkgs.nixlore.dev>
In-Reply-To: <591270.patch.5ac4f2f124ea@nixpkgs.nixlore.dev>
References: <591270@nixpkgs.nixlore.dev> <591270.patch.5ac4f2f124ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591270#discussion_r4655129781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dettato/default.nix b/pkgs/development/python-modules/dettato/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    safetensors
> +  ];
> +
> +  meta = with lib; {
> +    description = "Multi-instrument audio-to-MIDI transcriber";
> +    homepage = "https://github.com/kobimusic/dettato";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ astro ];

```suggestion
  meta = {
    description = "Multi-instrument audio-to-MIDI transcriber";
    homepage = "https://github.com/kobimusic/dettato";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ astro ];
```
