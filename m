From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/vaultwarden: enable TLS
Date: Sun, 21 Dec 2025 02:04:20 +0000
Message-ID: <472563.rc2637494777@nixpkgs.nixlore.dev>
In-Reply-To: <472563.rc2636669034@nixpkgs.nixlore.dev>
References: <472563@nixpkgs.nixlore.dev> <472563.rc2636669034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472563#discussion_r2637494777
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
> @@ -90,6 +90,13 @@ let
>  
>                driver.find_element(By.XPATH, "//button[contains(., 'Save')]").click()
>              '';
> +

I can't make it work. I've also seen a multiple tests in the `nixos/tests` generate tls certificates the same way I do. Mabye a simple example with nodes `acme`, `server`, and `client` where `server` runs an `nginx` and `client` curls from `https://server/file` would help me (and possibly others) on how to use `nixos/tests/common/acme/*`.
