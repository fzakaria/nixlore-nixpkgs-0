From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.32.1 -> 0.32.3
Date: Thu, 23 Jul 2026 18:55:34 +0000
Message-ID: <544928.rc3640619894@nixpkgs.nixlore.dev>
In-Reply-To: <544928.patch.ffc8c1c9eb5b@nixpkgs.nixlore.dev>
References: <544928@nixpkgs.nixlore.dev> <544928.patch.ffc8c1c9eb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544928#discussion_r3640619894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -112,11 +111,12 @@ let
> [...]
>    # instead of trying to clone over the network in the sandbox.
> +  llamaCppVersion = "b10091";
>    llamaCppSrc = fetchFromGitHub {
>      owner = "ggml-org";
>      repo = "llama.cpp";
> -    tag = "b9840";
> -    hash = "sha256-SlcBqlUSeXgGltk7fz1blp4DobypzkT8cw8a7dkVGiU=";
> +    tag = llamaCppVersion;

```suggestion
    tag = llamaCppTag;
```
