From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Tue, 15 Sep 2026 14:15:31 +0000
Message-ID: <563253.rc4016581624@nixpkgs.nixlore.dev>
In-Reply-To: <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev> <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4016581624
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +  nativeBuildInputs = [
> +    bison
> +    m4
> +    pkg-config
> +    python3
> +    python3.pkgs.wrapPython
> +  ]
> +  ++ lib.optionals withDocs [ asciidoc ];

reading from

> If you want to build the HTML and/or manual pages then you will need an AsciiDoc processor. The supported processors, in order of preference, are asciidoctor, asciidoc(-py3)/a2x, and asciidoc3/a2x3.

https://github.com/ntpsec/ntpsec/blob/master/INSTALL.adoc


```suggestion
  ++ lib.optionals withDocs [ asciidoctor ];
```
