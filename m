From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 0.6.0 -> 0.7.0
Date: Thu, 29 Oct 2026 23:56:02 +0000
Message-ID: <577927.rc4419117764@nixpkgs.nixlore.dev>
In-Reply-To: <577927.rc4363926055@nixpkgs.nixlore.dev>
References: <577927@nixpkgs.nixlore.dev> <577927.rc4363926055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577927#discussion_r4419117764
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -117,16 +117,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      owner = "ggml-org";
>      repo = "llama.cpp";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-l6l6JIlIVTaVC6xh5M4fRHFtXsweQuugtkNTWHcZZF4=";
> +    hash = "sha256-pEDYgI3AMTU+cekvRX7NNt5wddznydQSNuerswvEpsA=";
>    };
>  
>    patches = [

> Are we to keep any other empty lists in case we may need them later, or just patches?

it's llama, of course there are going to be patches...
