From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: fix ignorePatterns error
Date: Fri, 20 Mar 2026 09:56:38 +0000
Message-ID: <496885.rc2964880321@nixpkgs.nixlore.dev>
In-Reply-To: <496885.patch.62e64cd2b669@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev> <496885.patch.62e64cd2b669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885#discussion_r2964880321
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
> @@ -124,6 +124,15 @@ let
>        id = "DeleteMe";

Let's just put the `payload`s here:

```suggestion
      id = "DeleteMe";
      path = "/var/lib/syncthing/DeleteMe";
```
