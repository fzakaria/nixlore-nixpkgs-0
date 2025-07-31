From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove-references-to: Fix sanitizing headers when filenames have spaces in
Date: Thu, 31 Jul 2025 18:07:24 +0000
Message-ID: <429882.rc2246058403@nixpkgs.nixlore.dev>
In-Reply-To: <429882.rc2245979399@nixpkgs.nixlore.dev>
References: <429882@nixpkgs.nixlore.dev> <429882.rc2245979399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429882#discussion_r2246058403
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/remove-references-to/remove-references-to.sh b/pkgs/build-support/remove-references-to/remove-references-to.sh
> @@ -32,6 +32,6 @@ done
>  
>  for region in "${regions[@]}"; do
>      for hook in "${fixupHooks[@]}"; do
> -        eval "$hook" "$region"
> +        "$hook" "$region"
>      done

I have a world rebuild in the pipeline anyway, so if you want to push it untested I can fold it in to test.
