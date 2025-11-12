From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piko: init at 0.10.0
Date: Wed, 12 Nov 2025 08:13:26 +0000
Message-ID: <460880.rc2517330139@nixpkgs.nixlore.dev>
In-Reply-To: <460880.patch.5d1508cf5b41@nixpkgs.nixlore.dev>
References: <460880@nixpkgs.nixlore.dev> <460880.patch.5d1508cf5b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460880#discussion_r2517330139
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piko/package.nix b/pkgs/by-name/pi/piko/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-2fQQNVUnQVhDHVJwpLs/1Is9N9paq9izvrlrFVzRgfk=";
> +  };
> +
> +  vendorHash = "sha256-pkUVp9O8VrfRmZtWDgFj/hqlqQsfEhnPPe6Hi92d3eU=";
> +
> +  meta = {
> +    description = "An open-source alternative to Ngrok, designed to serve production traffic and be simple to host (particularly on Kubernetes)";

```suggestion
    description = "Open-source alternative to Ngrok, designed to serve production traffic and be simple to host (particularly on Kubernetes)";
```
