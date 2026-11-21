From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dettato: init at 2.0.0
Date: Sat, 21 Nov 2026 21:40:27 +0000
Message-ID: <591270.rc4655125875@nixpkgs.nixlore.dev>
In-Reply-To: <591270.patch.3dec58525765@nixpkgs.nixlore.dev>
References: <591270@nixpkgs.nixlore.dev> <591270.patch.3dec58525765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591270#discussion_r4655125875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pretty-midi/default.nix b/pkgs/development/python-modules/pretty-midi/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    importlib-resources
> +  ];
> +
> +  meta = with lib; {
> +    description = "Functions and classes for handling MIDI data conveniently.";
> +    homepage = "https://github.com/craffel/pretty-midi/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ astro ];

```suggestion
  meta = {
    description = "Functions and classes for handling MIDI data conveniently";
    homepage = "https://github.com/craffel/pretty-midi/";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ astro ];
```
