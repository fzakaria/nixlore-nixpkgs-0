From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: regenerate authorized_principals on startup
Date: Sun, 02 Aug 2026 18:28:47 +0000
Message-ID: <547487.rc3699986918@nixpkgs.nixlore.dev>
In-Reply-To: <547487.r4839268975@nixpkgs.nixlore.dev>
References: <547487@nixpkgs.nixlore.dev> <547487.r4839268975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547487#discussion_r3699986918
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
> @@ -50,13 +81,18 @@ let
>                  DEFAULT_PUSH_CREATE_PRIVATE = false;
>                };
>                settings.metrics.ENABLED = true;
> +              # Allow registering SSH certificate principals (user's own username),
> +              # exercised by the authorized_principals regeneration subtest.

```suggestion
```
this just restates the option name and its value
