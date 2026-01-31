From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scx-loader: init scx-loader at 1.1.1
Date: Sat, 31 Jan 2026 15:03:52 +0000
Message-ID: <483360.rc2749657720@nixpkgs.nixlore.dev>
In-Reply-To: <483360.patch.5fd895741491@nixpkgs.nixlore.dev>
References: <483360@nixpkgs.nixlore.dev> <483360.patch.5fd895741491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483360#discussion_r2749657720
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -52,6 +48,8 @@
>  
>  - [Shoko](https://shokoanime.com), an anime management system. Available as [services.shoko](#opt-services.shoko.enable).
>  
> +- [services.scx_loader](https://github.com/sched-ext/scx/tree/main/tools/scx_loader), an alternative service for loading and configuring scx schedulers on boot.

```suggestion
- [services.scx_loader](https://github.com/sched-ext/scx/tree/main/tools/scx_loader), an alternative service for loading and configuring scx schedulers on boot and dynamically.
```

Feel free to word this differently, but we should convey the fact that it also allows for dynamic loading and configuration during runtime.
