From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Sat, 13 Jun 2026 02:01:57 +0000
Message-ID: <520061.rc3407150630@nixpkgs.nixlore.dev>
In-Reply-To: <520061.rc3253341917@nixpkgs.nixlore.dev>
References: <520061@nixpkgs.nixlore.dev> <520061.rc3253341917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061#discussion_r3407150630
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -676,9 +676,50 @@ If you do need to create this sort of patch file, one way to do so is with git:
> [...]
> -Before removing a package, one should try to find a new maintainer or fix smaller issues first.
> +If your package is widely used (by other packages, NixOS modules, or end-user configs), give people more warnings before you remove it.
> +
> +### Deprecation before removal
> +
> +Evaluation-time warnings are the only channel that reliably reaches every user.
> +
> +You should include removals/deprecations into the release notes.

On that basis, is it worth including something along the lines of:

```suggestion
Only significant removals/deprecations should be mentioned in the release notes.
```

?

It seems many of us are "following precedent" and including trivial removals in the release notes, it'd be helpful to have a sentence to point at when suggesting such release notes be omitted.
