From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure-mcp-light: init at 0.2.2
Date: Thu, 13 Aug 2026 15:42:05 +0000
Message-ID: <538716.rc3776813017@nixpkgs.nixlore.dev>
In-Reply-To: <538716.rc3775489613@nixpkgs.nixlore.dev>
References: <538716@nixpkgs.nixlore.dev> <538716.rc3775489613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538716#discussion_r3776813017
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clojure-mcp-light/package.nix b/pkgs/by-name/cl/clojure-mcp-light/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Simple Clojure tooling for AI coding assistants";
> +    homepage = "https://github.com/bhauman/clojure-mcp-light";
> +    changelog = "https://github.com/bhauman/clojure-mcp-light/blob/${finalAttrs.src.rev}/CHANGELOG.md";

I think rev = tag, so it shouldn't matter, but I'm updating it for consistency.
