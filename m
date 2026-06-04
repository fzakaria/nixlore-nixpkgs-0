From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add readme
Date: Thu, 04 Jun 2026 07:17:50 +0000
Message-ID: <527771.rc3354195439@nixpkgs.nixlore.dev>
In-Reply-To: <527771.patch.dc6f2c134f1f@nixpkgs.nixlore.dev>
References: <527771@nixpkgs.nixlore.dev> <527771.patch.dc6f2c134f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527771#discussion_r3354195439
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/README.md b/pkgs/os-specific/linux/systemd/README.md
> @@ -0,0 +1,83 @@
> [...]
> +Nixpkgs. Please read this carefully if you want to open a PR for systemd.
> +
> +1. In your fork of Nixpkgs, create a new branch from the merge base of the
> +   master branch and staging. Changes to systemd need to target staging and
> +   this helps to keep the number of rebuilds minimal.
> +
> +```sh
> +git checkout -b systemd-changes $(git merge-base upstream/master upstream/staging)

Ugh old git cli...

```suggestion
git switch -c systemd-changes $(git merge-base upstream/master upstream/staging)
```
Though i guess that is a matter of preference...
