From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Sun, 24 May 2026 08:02:15 +0000
Message-ID: <519226.rc3294099260@nixpkgs.nixlore.dev>
In-Reply-To: <519226.rc3255867411@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.rc3255867411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3294099260
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +    inherit (finalAttrs) src missingHashes patches;
> +    hash = "sha256-o0u9dAoo0sTEV+kjQg8TjRNAIcx8fqfk79HsDwAXriA=";
> +  };
> +
> +  postConfigure = ''
> +    cp -r ${electron.dist} electron-dist
> +    chmod u+w -R electron-dist
> +  '';

sorry, i meant search is all of nixpkgs
