From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses: improve doc-comments
Date: Fri, 11 Sep 2026 15:01:05 +0000
Message-ID: <562286.rc3990452826@nixpkgs.nixlore.dev>
In-Reply-To: <562286.patch.295b7d18054e@nixpkgs.nixlore.dev>
References: <562286@nixpkgs.nixlore.dev> <562286.patch.295b7d18054e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562286#discussion_r3990452826
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/operators.nix b/lib/licenses/operators.nix
> @@ -85,22 +96,25 @@
> [...]
> +    # Inputs
>  
> -    ```nix
> -    PLUS lib.licenses.eupl11
> -    => { licenseType = "plus"; operator = "+"; license = lib.licenses.eupl11; };
> -    ```
> +    `license`
> +    : License to wich apply an exception

Can you also fix this sentence :D
