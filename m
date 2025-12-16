From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angrr: 0.1.5 -> 0.2.0
Date: Tue, 16 Dec 2025 13:12:38 +0000
Message-ID: <471312.rc2623237638@nixpkgs.nixlore.dev>
In-Reply-To: <471312.patch.62ea5b9ae7d4@nixpkgs.nixlore.dev>
References: <471312@nixpkgs.nixlore.dev> <471312.patch.62ea5b9ae7d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471312#discussion_r2623237638
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/angrr.nix b/nixos/modules/services/misc/angrr.nix
> @@ -61,10 +267,28 @@ in
>            Extra command-line arguments pass to angrr.
>          '';
>        };
> +      config = lib.mkOption {

```suggestion
      settings = lib.mkOption {
```

Per rfc42
