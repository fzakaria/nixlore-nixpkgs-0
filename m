From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Wed, 14 Oct 2026 18:19:03 +0000
Message-ID: <544993.rc4274598449@nixpkgs.nixlore.dev>
In-Reply-To: <544993.patch.d58d659972a2@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.patch.d58d659972a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4274598449
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide/default.nix b/pkgs/development/rocq-modules/rocqide/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  prefixKey = "-prefix ";
> +
> +  useDune = true;
> +  opam-name = pname;
> +
> +  buildInputs = [
> +    copyDesktopItems
> +    wrapGAppsHook3

These should be `nativeBuildInputs` according to Claude (personally, I don't understand cross-compilation enough to be able to tell the difference).
