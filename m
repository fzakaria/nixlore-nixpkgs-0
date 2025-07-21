From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-tools: init at 0.11.3
Date: Mon, 21 Jul 2025 17:41:30 +0000
Message-ID: <427168.rc2219851555@nixpkgs.nixlore.dev>
In-Reply-To: <427168.patch.822dba5c8721@nixpkgs.nixlore.dev>
References: <427168@nixpkgs.nixlore.dev> <427168.patch.822dba5c8721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427168#discussion_r2219851555
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cortex-tools/package.nix b/pkgs/by-name/co/cortex-tools/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  subPackages = [
> +    "cmd/benchtool"
> +    "cmd/cortextool"
> +    "cmd/e2ealerting"
> +    "cmd/logtool"
> +  ];
> +

Should add a `postInstall` to generate the man pages and completions for each tool.
