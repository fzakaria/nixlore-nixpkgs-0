From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/printing-firefox-remote: init
Date: Thu, 10 Dec 2026 21:16:00 +0000
Message-ID: <600500.rc4879343370@nixpkgs.nixlore.dev>
In-Reply-To: <600500.patch.9208cba9ad54@nixpkgs.nixlore.dev>
References: <600500@nixpkgs.nixlore.dev> <600500.patch.9208cba9ad54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600500#discussion_r4879343370
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210211600.HqL_q_IA1N0Cb4KBARAPApxjSOUdMQboyG3PHqv7B-A@z>

> diff --git a/nixos/tests/printing-firefox-remote.nix b/nixos/tests/printing-firefox-remote.nix
> @@ -0,0 +1,82 @@
> +{
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +
> +{
> +  name = "cups-firefox-print";

```suggestion
  name = "printing-firefox-remote";
```
