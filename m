From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.32.1 -> 0.32.3
Date: Thu, 23 Jul 2026 18:56:23 +0000
Message-ID: <544928.rc3640625781@nixpkgs.nixlore.dev>
In-Reply-To: <544928.patch.97087f83d54f@nixpkgs.nixlore.dev>
References: <544928@nixpkgs.nixlore.dev> <544928.patch.97087f83d54f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544928#discussion_r3640625781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/update.sh b/pkgs/by-name/ol/ollama/update.sh
> @@ -0,0 +1,21 @@
> [...]
> +
> +ollama_src=$(nix-build --no-out-link -A ollama.src)
> +llama_cpp_version=$(<"$ollama_src/LLAMA_CPP_VERSION")
> +
> +if [[ -z "$llama_cpp_version" ]]; then
> +  echo "LLAMA_CPP_VERSION is empty" >&2
> +  exit 1
> +fi

That's nice, I like that
