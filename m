From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Fri, 04 Sep 2026 13:13:18 +0000
Message-ID: <557438.rc3934316261@nixpkgs.nixlore.dev>
In-Reply-To: <557438.rc3933398243@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.rc3933398243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r3934316261
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  };
> +
> +  patches = [
> +    # One of the tests that is executed checks path redaction from the logs,
> +    # and expects TMPDIR to be in /tmp. Since nix sets it inside the nix build,
> +    # we need to fix it to be able to execute those tests during the build.
> +    # This patch corresponds to the upstream PR
> +    # https://github.com/autobrr/upbrr/pull/431 which fixs this.

Yeah that makes sense. I guess it's not worth removing now, it'll get removed when the next version comes out anyway if that goes in.
