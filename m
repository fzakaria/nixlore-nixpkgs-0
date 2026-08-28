From: "idkdontaskm3" <idkdontaskm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskim: init at 0.3.0
Date: Fri, 28 Aug 2026 23:08:37 +0000
Message-ID: <557174.rc3884612398@nixpkgs.nixlore.dev>
In-Reply-To: <557174.rc3880921403@nixpkgs.nixlore.dev>
References: <557174@nixpkgs.nixlore.dev> <557174.rc3880921403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557174#discussion_r3884612398
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskim/package.nix b/pkgs/by-name/ta/taskim/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  cargoHash = "sha256-38e+xrZNRwqDvOsgBkFL3mtff2UuPGtsp9vJLKfuy6s=";
> +
> +  meta = {
> +    description = "TUI Task Manager with vim-ish motions";
> +    homepage = "https://github.com/RohanAdwankar/taskim";
> +    license = with lib.licenses; [ mit ];

should be done now, also got the maintainer error fixed (i think, just got my older PR with the maintainers list update merged)
