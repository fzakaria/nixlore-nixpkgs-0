From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Hard-code log directory to /var/log/murmur
Date: Sat, 20 Sep 2025 17:16:49 +0000
Message-ID: <442806.rc2365719417@nixpkgs.nixlore.dev>
In-Reply-To: <442806.patch.f6d9a910e6dc@nixpkgs.nixlore.dev>
References: <442806@nixpkgs.nixlore.dev> <442806.patch.f6d9a910e6dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442806#discussion_r2365719417
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -51,6 +51,15 @@ let
> [...]
>  in
>  {
> +
> +  imports = [
> +    (lib.mkRemovedOptionModule [
> +      "services"
> +      "murmur"
> +      "logfile"

```suggestion
      "logFile"
```

Small typo that prevents the message to be shown.
