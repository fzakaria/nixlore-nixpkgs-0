From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 16 Oct 2026 12:08:03 +0000
Message-ID: <560431.rc4294481326@nixpkgs.nixlore.dev>
In-Reply-To: <560431.r5547547372@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.r5547547372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r4294481326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/moonshine.nix b/nixos/tests/moonshine.nix
> @@ -0,0 +1,101 @@
> [...]
> +            port_https = 48084;
> +          };
> +          stream = {
> +            port = 48110;
> +            video.port = 48098;
> +            control.port = 48099;
> +            audio.port = 48100;
> +          };

```suggestion
```
we can test the defaults
