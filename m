From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/vaultwarden: enable TLS
Date: Sat, 20 Dec 2025 01:32:28 +0000
Message-ID: <472563.rc2636678118@nixpkgs.nixlore.dev>
In-Reply-To: <472563.rc2636669034@nixpkgs.nixlore.dev>
References: <472563@nixpkgs.nixlore.dev> <472563.rc2636669034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472563#discussion_r2636678118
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

Will https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/common/acme/client/default.nix work?
