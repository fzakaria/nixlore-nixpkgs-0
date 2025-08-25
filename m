From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucide: init at 0.541.0
Date: Mon, 25 Aug 2025 13:52:08 +0000
Message-ID: <436766.rc2298173402@nixpkgs.nixlore.dev>
In-Reply-To: <436766.r3151549711@nixpkgs.nixlore.dev>
References: <436766@nixpkgs.nixlore.dev> <436766.r3151549711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436766#discussion_r2298173402
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/lucide/default.nix b/pkgs/data/fonts/lucide/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://lucide.dev/";
> +    description = "Open-source icon library that provides 1000+ icons";
> +    platforms = platforms.all;
> +    license = licenses.isc;
> +    maintainers = [ "janTatesa" ];

```suggestion
    maintainers = with lib.maintainers; [ janTatesa ];
```
Maintainers are attributes declared in [`maintainers/maintainer.list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix), not strings.
