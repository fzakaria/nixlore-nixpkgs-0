From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.openwakeword: init at 0.6.0
Date: Tue, 05 May 2026 18:24:59 +0000
Message-ID: <516731.rc3190665479@nixpkgs.nixlore.dev>
In-Reply-To: <516731@nixpkgs.nixlore.dev>
References: <516731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516731#discussion_r3190665479
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openwakeword/default.nix b/pkgs/development/python-modules/openwakeword/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [
> +    "openwakeword"
> +    "openwakeword.model"
> +  ];
> +
> +  doCheck = false;

disabled checks must be commented: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages

> If checks are partially or fully disabled, document why.
