From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firezone-server: 0-unstable-2025-03-15 -> 0-unstable-2025-08-31
Date: Fri, 05 Sep 2025 18:48:20 +0000
Message-ID: <433162.rc2325810284@nixpkgs.nixlore.dev>
In-Reply-To: <433162.rc2325467830@nixpkgs.nixlore.dev>
References: <433162@nixpkgs.nixlore.dev> <433162.rc2325467830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433162#discussion_r2325810284
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firezone/firezone.nix b/nixos/tests/firezone/firezone.nix
> @@ -62,14 +94,22 @@ in
> [...]
>                  client = {
>                    type = "service_account";
>                    name = "A client";
>                    email = "client@example.com";
>                  };
>                };
> +              # service accounts aren't members of 'Everyone' so we need to add a separate group
> +              groups.main = {

added a short release note. Hopefully that suffices.
