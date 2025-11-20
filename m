From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchtune: init at 0.6.1
Date: Thu, 20 Nov 2025 23:40:53 +0000
Message-ID: <460933.rc2548060162@nixpkgs.nixlore.dev>
In-Reply-To: <460933.patch.f81081372e42@nixpkgs.nixlore.dev>
References: <460933@nixpkgs.nixlore.dev> <460933.patch.f81081372e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460933#discussion_r2548060162
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchtune/default.nix b/pkgs/development/python-modules/torchtune/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +    tiktoken
> +    tokenizers
> +    torch
> +    torchao
> +    torchdata
> +    torchvision
> +    tqdm
> +  ];

Missing `huggingface_hub[hf_transfer]`?

Also maybe add comments near `torchao` and `torchvision` saying that while they are not in the dependencies array they are imported in the code.
