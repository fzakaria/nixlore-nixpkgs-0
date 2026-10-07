From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mitmdump: init module
Date: Wed, 07 Oct 2026 12:13:40 +0000
Message-ID: <430912.rc4206720194@nixpkgs.nixlore.dev>
In-Reply-To: <430912.patch.d1a85fa112f9@nixpkgs.nixlore.dev>
References: <430912@nixpkgs.nixlore.dev> <430912.patch.d1a85fa112f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430912#discussion_r4206720194
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mitmdump/manual.md b/nixos/modules/services/networking/mitmdump/manual.md
> @@ -0,0 +1,200 @@
> +# Mitmdump {#module-services-mitmdump}
> +
> +[mitmproxy][] is a set of tools that provide an interactive, SSL/TLS-capable intercepting proxy for HTTP/1, HTTP/2, and WebSockets.
> +[mitmdump][] is the command-line non-interactive version of mitmproxy.
> +
> +This module sets up one or multiple instances of mitmdump in [reverse proxy][] mode

```suggestion
This module sets up one or multiple instances of mitmdump.

By default it uses [reverse proxy][] mode
```

I think it would be nice to separate the general setup cardinality from its specific features.
That way it is easier to scan for people, because they are seperated by linebreak.
