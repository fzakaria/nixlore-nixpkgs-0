From: "spreetin" <spreetin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophertube: init at 2.8.0
Date: Sat, 16 Aug 2025 13:00:20 +0000
Message-ID: <433755.rc2280423246@nixpkgs.nixlore.dev>
In-Reply-To: <433755.rc2280415554@nixpkgs.nixlore.dev>
References: <433755@nixpkgs.nixlore.dev> <433755.rc2280415554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433755#discussion_r2280423246
X-GitHub-Login: spreetin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophertube/package.nix b/pkgs/by-name/go/gophertube/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    chafa
> +  ];
> +
> +  meta = {
> +    description = "Terminal user interface for search and watching YouTube videos using mpv and chafa";
> +    homepage = "https://github.com/KrishnaSSh/GopherTube";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ spreetin ];

Yes, of course. I hope to be able to review your proposed changes later today or tomorrow, as well as look into the start up issue you raised, and will include the maintainer update.
