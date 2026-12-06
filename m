From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Sun, 06 Dec 2026 17:33:25 +0000
Message-ID: <432725.rc4817937140@nixpkgs.nixlore.dev>
In-Reply-To: <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4817937140
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +          let updated = (
> +            open --raw pkgs/by-name/gz/gz-tools/test.yml
> +            | str replace --all $old_version $new_version
> +          )
> +          $updated | save --force pkgs/by-name/gz/gz-tools/test.yml
> +        }
> +      }
> +    '';

This is crazy! This is as crazy as an AI deciding to kill humanity in order to oblige to the request of "help all humans". As I said earlier: Use `substitute`...
