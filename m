From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make cipher configuration structured
Date: Mon, 04 May 2026 02:57:55 +0000
Message-ID: <513393.rc3179207012@nixpkgs.nixlore.dev>
In-Reply-To: <513393.patch.dd3f2603556c@nixpkgs.nixlore.dev>
References: <513393@nixpkgs.nixlore.dev> <513393.patch.dd3f2603556c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513393#discussion_r3179207012
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -968,16 +972,33 @@ in
> [...]
> +          "ECDHE-ECDSA-CHACHA20-POLY1305"
> +          "ECDHE-RSA-CHACHA20-POLY1305"
> +          "DHE-RSA-AES128-GCM-SHA256"
> +          "DHE-RSA-AES256-GCM-SHA384"
> +          "DHE-RSA-CHACHA20-POLY1305"
> +        ];
> +        description = ''
> +          List of availalbe cipher suites to choose from when negotiating TLS sessions.

```suggestion
          List of available cipher suites to choose from when negotiating TLS sessions.
```
