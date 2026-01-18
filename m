From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: init at 0.8.3
Date: Sun, 18 Jan 2026 17:42:26 +0000
Message-ID: <478977.rc2702595721@nixpkgs.nixlore.dev>
In-Reply-To: <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
References: <478977@nixpkgs.nixlore.dev> <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478977#discussion_r2702595721
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Anti-DPI software for bypassing DPI systems";
> +    homepage = "https://github.com/bol-van/zapret2";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = [ ];

Add an entry for yourself in `maintainers/maintainer-list.nix` (as a separate commit before the main one) and then add it here


```suggestion
    maintainers = with lib.maintainers; [ yourname ];
```
