From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add readme
Date: Thu, 04 Jun 2026 07:16:24 +0000
Message-ID: <527771.rc3354188314@nixpkgs.nixlore.dev>
In-Reply-To: <527771.patch.dc6f2c134f1f@nixpkgs.nixlore.dev>
References: <527771@nixpkgs.nixlore.dev> <527771.patch.dc6f2c134f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527771#discussion_r3354188314
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/README.md b/pkgs/os-specific/linux/systemd/README.md
> @@ -0,0 +1,83 @@
> [...]
> +
> +## Preparing and Testing Changes
> +
> +Changing systemd (most importantly updating!) is quite cumbersome:
> +
> +- It is very close to the root of the dependency tree and thus causes rebuilds
> +  of a lot of packages. It always needs to target staging.
> +- ALL tests need to be rebuild if systemd changes because systemd is a

```suggestion
- ALL tests need to be rebuilt if systemd changes because systemd is a
```
