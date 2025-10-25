From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 2.0.26 -> 2.0.27
Date: Sat, 25 Oct 2025 09:44:07 +0000
Message-ID: <455484.rc2462694207@nixpkgs.nixlore.dev>
In-Reply-To: <455484.patch.f91c5e3f4ff7@nixpkgs.nixlore.dev>
References: <455484@nixpkgs.nixlore.dev> <455484.patch.f91c5e3f4ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455484#discussion_r2462694207
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package-lock.json b/pkgs/by-name/cl/claude-code/package-lock.json
> @@ -1,12 +1,17 @@
> [...]
>      "": {
> -      "name": "@anthropic-ai/claude-code",
> -      "version": "2.0.26",
> +      "dependencies": {
> +        "@anthropic-ai/claude-code": "^2.0.27"
> +      }
> +    },
> +    "node_modules/@anthropic-ai/claude-code": {

Why add this line？Please diff the lockfile changes
