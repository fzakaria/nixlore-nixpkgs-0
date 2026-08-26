From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sm64ap: init at 0-unstable-2026-07-27
Date: Wed, 26 Aug 2026 02:58:12 +0000
Message-ID: <556081.rc3859285642@nixpkgs.nixlore.dev>
In-Reply-To: <556081.patch.fd7214086778@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev> <556081.patch.fd7214086778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081#discussion_r3859285642
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ix/ixwebsocket/package.nix b/pkgs/by-name/ix/ixwebsocket/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ]
> +  ++ lib.optional useTLS openssl;
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    homepage = "https://github.com/machinezone/IXWebSocket";
> +    description = "A C++ library for WebSocket client and server development";

```suggestion
    description = "C++ library for WebSocket client and server development";
```
