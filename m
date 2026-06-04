From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add readme
Date: Thu, 04 Jun 2026 09:48:24 +0000
Message-ID: <527771.rc3355035169@nixpkgs.nixlore.dev>
In-Reply-To: <527771.rc3354195439@nixpkgs.nixlore.dev>
References: <527771@nixpkgs.nixlore.dev> <527771.rc3354195439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527771#discussion_r3355035169
X-GitHub-Login: nikstur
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

I'm don't have a strong preference. Changed it to switch.
