From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: keep other attributes of `f` in `setFunctionArgs`
Date: Fri, 24 Oct 2025 22:03:56 +0000
Message-ID: <455340.rc2462116871@nixpkgs.nixlore.dev>
In-Reply-To: <455340.rc2462070419@nixpkgs.nixlore.dev>
References: <455340@nixpkgs.nixlore.dev> <455340.rc2462070419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455340#discussion_r2462116871
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -1004,11 +1004,18 @@ in
> [...]
>      : 2\. Function argument
>    */
> -  setFunctionArgs = f: args: {
> -    # TODO: Should we add call-time "type" checking like built in?
> -    __functor = self: f;
> -    __functionArgs = args;
> -  };
> +  setFunctionArgs =

The impact and the motivation behind this change is a bit unclear to me right now. Could you elaborate?
