From: "spreetin" <spreetin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophertube: init at 2.8.0
Date: Sat, 16 Aug 2025 15:54:24 +0000
Message-ID: <433755.rc2280486298@nixpkgs.nixlore.dev>
In-Reply-To: <433755.rc2278462654@nixpkgs.nixlore.dev>
References: <433755@nixpkgs.nixlore.dev> <433755.rc2278462654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433755#discussion_r2280486298
X-GitHub-Login: spreetin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophertube/package.nix b/pkgs/by-name/go/gophertube/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  vendorHash = "sha256-WfVoCxzMk+h4AP1zgTNRXTpj8Ltu71YrsQ7OoU3Y4tg=";
> +
> +  buildInputs = [
> +    mpv
> +    fzf
> +    chafa
> +  ];

Nice changes. Tried them out, and it now does work even in a completely clean, pure nix-shell.
