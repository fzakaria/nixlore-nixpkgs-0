From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.32.1 -> 0.32.3
Date: Thu, 23 Jul 2026 22:15:59 +0000
Message-ID: <544928.rc3641720229@nixpkgs.nixlore.dev>
In-Reply-To: <544928.rc3640617976@nixpkgs.nixlore.dev>
References: <544928@nixpkgs.nixlore.dev> <544928.rc3640617976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544928#discussion_r3641720229
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -112,11 +111,12 @@ let
>    # vendored in-tree. Pre-stage the pin (tracks upstream's
>    # `LLAMA_CPP_VERSION` file) so the FetchContent step uses our copy
>    # instead of trying to clone over the network in the sandbox.
> +  llamaCppVersion = "b10091";

I don't mind either, but maybe I prefer to keep llamaCppVersion little bit more since the file is named LLAMA_CPP_VERSION.
