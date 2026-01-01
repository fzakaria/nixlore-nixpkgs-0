From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-rss-feed: init at 1.3.0
Date: Thu, 01 Jan 2026 00:58:08 +0000
Message-ID: <475605.rc2656017037@nixpkgs.nixlore.dev>
In-Reply-To: <475605.patch.e1995060757f@nixpkgs.nixlore.dev>
References: <475605@nixpkgs.nixlore.dev> <475605.patch.e1995060757f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475605#discussion_r2656017037
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-rss-feed/package.nix b/pkgs/by-name/md/mdbook-rss-feed/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "mdBook preprocessor that generates RSS, Atom, and JSON feeds with rich HTML previews, optional full-content entries, and pagination support.";

```suggestion
    description = "mdBook preprocessor that generates RSS, Atom, and JSON feeds with rich HTML previews, optional full-content entries, and pagination support";
```
