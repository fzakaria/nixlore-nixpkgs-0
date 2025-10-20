From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termirs: init at 0.2.0
Date: Mon, 20 Oct 2025 16:07:58 +0000
Message-ID: <453751.rc2445470527@nixpkgs.nixlore.dev>
In-Reply-To: <453751.patch.f012a21caf3a@nixpkgs.nixlore.dev>
References: <453751@nixpkgs.nixlore.dev> <453751.patch.f012a21caf3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453751#discussion_r2445470527
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termirs/package.nix b/pkgs/by-name/te/termirs/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    description = "Modern, async SSH terminal client built with Rust and Ratatui";
> +    longDescription = ''
> +      TermiRs provides a fast, secure, and user-friendly terminal
> +      interface for managing SSH connections with advanced features
> +      like secure file transfers and encrypted configuration storage.
> +    '';
> +    homepage = "https://github.com/caelansar/termirs";
> +    license = lib.licenses.unfree; # FIXME: https://github.com/caelansar/termirs/issues/4

The mit license has been added.
