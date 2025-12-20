From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/vaultwarden: enable TLS
Date: Sat, 20 Dec 2025 01:19:16 +0000
Message-ID: <472563.rc2636669034@nixpkgs.nixlore.dev>
In-Reply-To: <472563.patch.23c39a65ac99@nixpkgs.nixlore.dev>
References: <472563@nixpkgs.nixlore.dev> <472563.patch.23c39a65ac99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472563#discussion_r2636669034
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
> @@ -90,6 +90,13 @@ let
>  
>                driver.find_element(By.XPATH, "//button[contains(., 'Save')]").click()
>              '';
> +

Use https://github.com/NixOS/nixpkgs/tree/master/nixos/tests/common/acme/server instead if possible, this saves us from manually generating TLS certificates.
