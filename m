From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.awscc: init at 1.50.0
Date: Tue, 29 Jul 2025 11:42:11 +0000
Message-ID: <429325.rc2239529809@nixpkgs.nixlore.dev>
In-Reply-To: <429325.patch.3400a931bfa8@nixpkgs.nixlore.dev>
References: <429325@nixpkgs.nixlore.dev> <429325.patch.3400a931bfa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429325#discussion_r2239529809
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
> @@ -134,6 +134,15 @@
>      "spdx": "MPL-2.0",
>      "vendorHash": "sha256-low0aq3i3pmqbadYg1VZra+ZzoV6nqyGutf8xzaces0="
>    },
> +  "awscc": {
> +    "hash": "sha256-9/z8Al6JRsWyBgrcz53EuI9Quco9LAVMLrWWqmhEyMk=",
> +    "homepage": "https://registry.terraform.io/providers/hashicorp/aws",

```suggestion
    "homepage": "https://registry.terraform.io/providers/hashicorp/awscc",
```
