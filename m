From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] garage_1: mark as eol, nixos/garage: improve and fix option descriptions
Date: Tue, 03 Nov 2026 19:13:57 +0000
Message-ID: <582016.rc4459315268@nixpkgs.nixlore.dev>
In-Reply-To: <582016.patch.b7e023fa4da6@nixpkgs.nixlore.dev>
References: <582016@nixpkgs.nixlore.dev> <582016.patch.b7e023fa4da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582016#discussion_r4459315268
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.md b/nixos/modules/services/web-servers/garage.md
> @@ -1,87 +1,23 @@
> [...]
> -  garage_1_2_0 = generic {
> -    version = "1.2.0";
> -    sha256 = "0000000000000000000000000000000000000000000000000000";
> -    eol = true;
> -  };
> -}
> -```
> +Minor Versions of the same major version are compatible with each other and NixOS will provide

```suggestion
Minor versions of the same major version are compatible with each other and NixOS will provide
```
