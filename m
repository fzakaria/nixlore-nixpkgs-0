From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Sat, 13 Jun 2026 01:59:11 +0000
Message-ID: <520061.rc3407142679@nixpkgs.nixlore.dev>
In-Reply-To: <520061.rc3253342371@nixpkgs.nixlore.dev>
References: <520061@nixpkgs.nixlore.dev> <520061.rc3253342371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061#discussion_r3407142679
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -676,9 +676,50 @@ If you do need to create this sort of patch file, one way to do so is with git:
> [...]
> +Before removing a package, try to find a new maintainer or fix smaller issues first.
>  
> -Before removing a package, one should try to find a new maintainer or fix smaller issues first.
> +If your package is widely used (by other packages, NixOS modules, or end-user configs), give people more warnings before you remove it.
> +
> +### Deprecation before removal
> +
> +Evaluation-time warnings are the only channel that reliably reaches every user.

I guess we could reconsider this as a wording nit. Something like:
```suggestion
Evaluation-time warnings are the most likely channel to reach users.
```

I'm not sure it's worth explicitly caveating that even eval warnings can be missed, especially when automation is involved.
