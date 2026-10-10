From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtfi2: init at version 0.6.0
Date: Sat, 10 Oct 2026 17:20:22 +0000
Message-ID: <572491.rc4238519145@nixpkgs.nixlore.dev>
In-Reply-To: <572491.patch.eee674631996@nixpkgs.nixlore.dev>
References: <572491@nixpkgs.nixlore.dev> <572491.patch.eee674631996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572491#discussion_r4238519145
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wt/wtfi2/package.nix b/pkgs/by-name/wt/wtfi2/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Live, visual network-path diagnostic that pinpoints exactly where your Wi-Fi connection dies - and how to fix it.";

This doesn't follow the guidelines for a description: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
