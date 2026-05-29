From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellijPlugins: move docs to wiki.nixos.org
Date: Fri, 29 May 2026 11:35:21 +0000
Message-ID: <525535.rc3324045042@nixpkgs.nixlore.dev>
In-Reply-To: <525535.patch.f84fa8eb11e8@nixpkgs.nixlore.dev>
References: <525535@nixpkgs.nixlore.dev> <525535.patch.f84fa8eb11e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525535#discussion_r3324045042
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/README.md b/pkgs/by-name/ze/zellij/plugins/README.md
> @@ -4,26 +4,36 @@ Zellij offers a Webassembly / WASI plugin system, allowing plugin developers to
>  develop plugins in many different languages. Currently, nixpkgs focuses only on
>  Rust plugins (the majority of them).
>  
> -Most of the plugins were generated using `nix-init` on [awesome-zellij].
> -Excluded plugins from that list (should be packaged later anyway):

Since we decided on packaging plugins only on request, I removed the mentions of https://github.com/zellij-org/awesome-zellij
