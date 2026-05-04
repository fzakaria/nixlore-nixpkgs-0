From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshp: init at 1.1.4
Date: Mon, 04 May 2026 13:28:49 +0000
Message-ID: <516412.rc3181872579@nixpkgs.nixlore.dev>
In-Reply-To: <516412.rc3181696024@nixpkgs.nixlore.dev>
References: <516412@nixpkgs.nixlore.dev> <516412.rc3181696024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516412#discussion_r3181872579
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    owner = "bahamas10";
> +    repo = "sshp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-E7nt+t1CS51YG16371LEPtQxHTJ54Ak+r0LP0erC9Mk=";
> +  };
> +
> +  preBuild = ''
> +    mkdir -p $out/man $out/bin

Alright, `/share` was missing, got it now I think: I added a custom installPhase based on the old PR but changed it to move it to a separate man output correctly.
