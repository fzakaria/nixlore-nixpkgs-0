From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: split out modular services options to a separate section
Date: Thu, 27 Aug 2026 04:14:26 +0000
Message-ID: <519015.rc3868664547@nixpkgs.nixlore.dev>
In-Reply-To: <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
References: <519015@nixpkgs.nixlore.dev> <519015.patch.336f623d78a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519015#discussion_r3868664547
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/modules/modular-services.section.md b/doc/modules/modular-services.section.md
> @@ -0,0 +1,108 @@
> [...]
> +  _class = "service";
> +  config = {
> +    process.argv = [ (lib.getExe config.foo.program) ];
> +  }
> +  // lib.optionalAttrs (options ? systemd) {
> +    # ... systemd-specific definitions ...
> +  };
> +}

It wouldn't hurt to add another example.
