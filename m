From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esh: 0.1.1 -> 0.3.2
Date: Tue, 19 May 2026 18:52:55 +0000
Message-ID: <516334.rc3268816529@nixpkgs.nixlore.dev>
In-Reply-To: <516334.rc3261080307@nixpkgs.nixlore.dev>
References: <516334@nixpkgs.nixlore.dev> <516334.rc3261080307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516334#discussion_r3268816529
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esh/package.nix b/pkgs/by-name/es/esh/package.nix
> @@ -8,39 +8,49 @@
>    runtimeShell,
>    binlore,
>    esh,
> +  coreutils,
> +  util-linux,

Ah, my LSP was throwing me one warning for `util-linux`. Must've been a fluke.
