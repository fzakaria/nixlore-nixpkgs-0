From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 11 Aug 2025 12:44:00 +0000
Message-ID: <432529.rc2266617939@nixpkgs.nixlore.dev>
In-Reply-To: <432529.rc2265451648@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev> <432529.rc2265451648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#discussion_r2266617939
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/contracts/fileBackup/restic.nix b/nixos/tests/contracts/fileBackup/restic.nix
> @@ -0,0 +1,32 @@
> [...]
> +{
> +  name = "contracts-fileBackup-restic";
> +  meta.maintainers = [ lib.maintainers.ibizaman ];
> +  # I tried using the following line but it leads to infinite recursion.
> +  # Instead, I made a hacky import. pkgs.callPackage was also giving an
> +  # infinite recursion.
> +  #
> +  #     } // config.contracts.fileBackup.behaviorTest {

I just assumed using import this way was more hacky or at least less favorable than relying on config.
