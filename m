From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: init Kaidan
Date: Thu, 11 Dec 2025 08:29:30 +0000
Message-ID: <469539.rc2609651215@nixpkgs.nixlore.dev>
In-Reply-To: <469539.patch.c8730adf1a46@nixpkgs.nixlore.dev>
References: <469539@nixpkgs.nixlore.dev> <469539.patch.c8730adf1a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469539#discussion_r2609651215
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kaidan/default.nix b/nixos/tests/kaidan/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +        wait_main_screen()
> +        click_position(366, 598) # chat address
> +        login_user(user)
> +        machine.sleep(1)
> +
> +      # add user to the contact list
> +      # NOTE: currently, we're hardcoding this to add to john's contact list,
> +      # since it's simpler than somhow reading the screen, determining where

```suggestion
      # since it's simpler than somehow reading the screen, determining where
```
