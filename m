From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] img4tool: init at 217
Date: Fri, 01 Aug 2025 04:33:42 +0000
Message-ID: <426901.rc2246874228@nixpkgs.nixlore.dev>
In-Reply-To: <426901.patch.6ec037c83bf2@nixpkgs.nixlore.dev>
References: <426901@nixpkgs.nixlore.dev> <426901.patch.6ec037c83bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426901#discussion_r2246874228
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/img4tool/package.nix b/pkgs/by-name/im/img4tool/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    leaveDotGit = true;
> +  };
> +
> +  postPatch = ''
> +    # Checking for libgeneral version still fails
> +    sed -i 's/libgeneral >= 75/libgeneral >= 1/' configure.ac
> +  '';
> +

```suggestion

  strictDeps = true;

```
