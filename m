From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/vaultwarden: enable TLS
Date: Sun, 21 Dec 2025 23:11:32 +0000
Message-ID: <472563.rc2638179752@nixpkgs.nixlore.dev>
In-Reply-To: <472563.rc2636669034@nixpkgs.nixlore.dev>
References: <472563@nixpkgs.nixlore.dev> <472563.rc2636669034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472563#discussion_r2638179752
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

Thank you, I verified you changes work. It seems I totally misunderstood `nixos/tests/common/acme` I thought it is a let's encrypt mock, which nginx uses to sign it's certificates, and by importing `acme`'s CA the client node would be able to accept tls traffic from the `server` node.

Anyway, it's working now, and I know how to use this certificate. Thank you very much @leona-ya

(I put your changes in my single commit, I hope this ok with you, because github won't give you props)
