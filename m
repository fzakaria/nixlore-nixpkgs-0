From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termirs: init at 0.2.0
Date: Wed, 12 Nov 2025 22:05:46 +0000
Message-ID: <453751.rc2519957567@nixpkgs.nixlore.dev>
In-Reply-To: <453751.rc2506155733@nixpkgs.nixlore.dev>
References: <453751@nixpkgs.nixlore.dev> <453751.rc2506155733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453751#discussion_r2519957567
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termirs/package.nix b/pkgs/by-name/te/termirs/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  meta = {
> +    description = "Modern, async SSH terminal client built with Rust and Ratatui";
> +    longDescription = ''
> +      TermiRs provides a fast, secure, and user-friendly terminal
> +      interface for managing SSH connections with advanced features
> +      like secure file transfers and encrypted configuration storage.
> +    '';
> +    homepage = "https://github.com/caelansar/termirs";

I'm not sure if this is the way to go, since it's not an actual changelog.
