From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth: refresh
Date: Wed, 22 Oct 2025 16:02:07 +0000
Message-ID: <454358.rc2452597141@nixpkgs.nixlore.dev>
In-Reply-To: <454358.patch.e6aa2e34a15e@nixpkgs.nixlore.dev>
References: <454358@nixpkgs.nixlore.dev> <454358.patch.e6aa2e34a15e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454358#discussion_r2452597141
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -331,6 +331,8 @@
>  
>  - `services.dnscrypt-proxy` gains a `package` option to specify dnscrypt-proxy package to use.
>  
> +- `boot.plymouth` gets a [`package`](#opt-boot.plymouth.package) option, so users can customize the package in the module.

```suggestion
- `boot.plymouth` now has a [`package`](#opt-boot.plymouth.package) option to specify the package used in the module.
```
