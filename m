From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ohsome-planet: init at 1.1.0
Date: Tue, 19 Aug 2025 13:14:42 +0000
Message-ID: <433363.rc2285242655@nixpkgs.nixlore.dev>
In-Reply-To: <433363.rc2275579845@nixpkgs.nixlore.dev>
References: <433363@nixpkgs.nixlore.dev> <433363.rc2275579845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433363#discussion_r2285242655
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/ohsome-planet/package.nix b/pkgs/by-name/oh/ohsome-planet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = pname;
> +    rev = "${version}";
> +    # FIXME: I didn't realize how to get the sha256 hash for the source
> +    sha256 = null;
> +  };
> +
> +  # FIXME: I didn't realize how to get the sha256 hash for maven
> +  mvnHash = null;

> Thanks for providing this but if you still can, could you teach me the process of how you got this value?

If you build the package with it set to an empty string `""`, the build would fail and the correct hash is shown.  There are other ways to get the hash, but this is the most straightforward way.
