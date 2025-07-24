From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .git-blame-ignore-revs: add nixfmt 1.0.0 commits
Date: Thu, 24 Jul 2025 18:22:05 +0000
Message-ID: <428114.rc2229236648@nixpkgs.nixlore.dev>
In-Reply-To: <428114.rc2229215467@nixpkgs.nixlore.dev>
References: <428114@nixpkgs.nixlore.dev> <428114.rc2229215467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428114#discussion_r2229236648
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
> @@ -281,3 +281,7 @@ b4532efe93882ae2e3fc579929a42a5a56544146
>  
>  # emacs: keep elpa/nongnu/melpa package overrides sorted
>  9f2faf683ed48704aa17f693208a13aa64e22181
> +
> +# nixfmt 1.0.0
> +62fe01651911043bd3db0add920af3d2935d9869
> +5a0711127cd8b916c3d3128f473388c8c79df0da

> Do we usually add new entries at the head or tail of the file?

I have always added at the bottom.

> I guess `# !autorebase nix-shell --run treefmt` ?

Ah, OK - added that. I have never used that autorebase thing, I like the git merge driver better.
