From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxguitar: build from source, add darwin support, update to 2.0.1
Date: Wed, 05 Nov 2025 12:10:01 +0000
Message-ID: <458083.rc2494195150@nixpkgs.nixlore.dev>
In-Reply-To: <458083.rc2493185807@nixpkgs.nixlore.dev>
References: <458083@nixpkgs.nixlore.dev> <458083.rc2493185807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458083#discussion_r2494195150
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuxguitar/package.nix b/pkgs/by-name/tu/tuxguitar/package.nix
> @@ -1,70 +1,262 @@
> [...]
> +
> +    # Create command-line wrapper script
> +    mkdir -p $out/bin
> +    cat > $out/bin/tuxguitar <<EOF
> +    #!/bin/sh
> +    exec "$out/Applications/TuxGuitar.app/Contents/MacOS/tuxguitar.sh" "\$@"
> +    EOF
> +    chmod +x $out/bin/tuxguitar

> > symlink doesn't work for some reason
> 
> OK. Let's put that as a comment, instead of the `creeate CL wrapper` comment, as the current comment is too obvious anyway.

comment updated
