From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-addr2line: init at 0.25.0
Date: Thu, 25 Sep 2025 05:29:29 +0000
Message-ID: <431216.rc2377775183@nixpkgs.nixlore.dev>
In-Reply-To: <431216.rc2311483294@nixpkgs.nixlore.dev>
References: <431216@nixpkgs.nixlore.dev> <431216.rc2311483294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431216#discussion_r2377775183
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-addr2line/package.nix b/pkgs/by-name/ru/rust-addr2line/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = {
> +    description = "Cross-platform `addr2line` clone written in Rust, using `gimli`";
> +    homepage = "https://github.com/gimli-rs/addr2line";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    maintainers = [ lib.maintainers.axka ];

> Not even a nit. Just unnecessary. Leaving it without the with; is marginally better for performance anyways.
> 
> If more people are added to maintainers, then we can talk.
> 
> This is fine how it is.

Yes that's true.  I usually add `with` because it's more diff friendly.  However, does this really impact the performance tho?  Since it's lazy loaded, I don't see how that can happen.  Correct me if I'm wrong.
