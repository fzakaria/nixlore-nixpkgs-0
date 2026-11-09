From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liberaforms: init at 4.11.2; init NixOS module and test
Date: Mon, 09 Nov 2026 08:09:13 +0000
Message-ID: <568938.rc4510606908@nixpkgs.nixlore.dev>
In-Reply-To: <568938.patch.cc4c28a24e97@nixpkgs.nixlore.dev>
References: <568938@nixpkgs.nixlore.dev> <568938.patch.cc4c28a24e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568938#discussion_r4510606908
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/liberaforms/settings.nix b/nixos/modules/services/networking/liberaforms/settings.nix
> @@ -0,0 +1,223 @@
> [...]
> +        "uk-UA"
> +        "zh-CN"
> +      ];
> +      default = "en-US";
> +      description = "Default language for the interface.";
> +    };
> +
> +    # TODO: read from file

I suggest to implement this in this pr itself, I don't know if it can be done in a followup pr, as migrating from secret in nix store to a file later seems unnecessary steps.
