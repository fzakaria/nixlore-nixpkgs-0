From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tron-terminal: init at 0.4.4
Date: Thu, 08 Oct 2026 21:10:20 +0000
Message-ID: <571851.rc4224165538@nixpkgs.nixlore.dev>
In-Reply-To: <571851.patch.4f26a85ac935@nixpkgs.nixlore.dev>
References: <571851@nixpkgs.nixlore.dev> <571851.patch.4f26a85ac935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571851#discussion_r4224165538
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tron-terminal/package.nix b/pkgs/by-name/tr/tron-terminal/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +
> +  meta = {
> +    description = "Fast GPU-accelerated terminal emulator";
> +    homepage = "https://github.com/skyline69/tron-terminal";
> +    changelog = "https://github.com/skyline69/tron-terminal/releases/tag/v${finalAttrs.version}";
> +    # Third-party ports retain their original licenses; see
> +    # https://github.com/skyline69/tron-terminal/blob/v0.4.4/examples/shaders/README.md
> +    license = with lib.licenses; [

i would prefer to keep only the main program licenses here (a.k.a. the source code licenses in the repo root)
