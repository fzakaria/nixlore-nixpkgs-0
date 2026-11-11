From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uabea: init at 8
Date: Wed, 11 Nov 2026 11:17:36 +0000
Message-ID: <583463.rc4537214582@nixpkgs.nixlore.dev>
In-Reply-To: <583463.patch.4775e7abe89c@nixpkgs.nixlore.dev>
References: <583463@nixpkgs.nixlore.dev> <583463.patch.4775e7abe89c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583463#discussion_r4537214582
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ua/uabea/deps.json b/pkgs/by-name/ua/uabea/deps.json
> @@ -0,0 +1,597 @@
> [...]
> +  {
> +    "pname": "Samboy063.WasmDisassembler",
> +    "version": "2022.0.2",
> +    "hash": "sha256-PXf2Id+uR9LVkirqpt/xwhZzM6yzNEZSQui2c8QirMU="
> +  },
> +  {
> +    "pname": "SixLabors.ImageSharp",
> +    "version": "3.1.4",

`SixLabors.ImageSharp` 3.1.4 is affected by several known security vulnerabilities, including high-severity advisories.So could we update this dependency and regenerate `deps.json`?
