From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flac2mp3: init at 1.0.1
Date: Sat, 28 Feb 2026 21:29:37 +0000
Message-ID: <494902.rc2867919545@nixpkgs.nixlore.dev>
In-Reply-To: <494902.rc2867683150@nixpkgs.nixlore.dev>
References: <494902@nixpkgs.nixlore.dev> <494902.rc2867683150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494902#discussion_r2867919545
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flac2mp3/package.nix b/pkgs/by-name/fl/flac2mp3/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.passthru.runtimeDeps}
> +  '';
> +
> +  passthru = {
> +    inherit runtimeDeps;
> +  };
> +
> +  meta = with lib; {

IMO `with lib` at the `meta` level is fine, but I'm clearly on the losing side of history on this one.

In this instance it is unused, so should probably be removed.
