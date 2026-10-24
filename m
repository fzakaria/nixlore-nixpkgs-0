From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 2048-qt: init at 0.1.6
Date: Sat, 24 Oct 2026 18:19:09 +0000
Message-ID: <446127.rc4368040088@nixpkgs.nixlore.dev>
In-Reply-To: <446127.patch.b813f5deaa43@nixpkgs.nixlore.dev>
References: <446127@nixpkgs.nixlore.dev> <446127.patch.b813f5deaa43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446127#discussion_r4368040088
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_2/_2048-qt/package.nix b/pkgs/by-name/_2/_2048-qt/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "The 2048 number game implemented in Qt";

<https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes>: I'd reword this as "Number merging game" or something to that effect.
