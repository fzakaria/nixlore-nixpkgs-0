From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnat-bootstrap: add sempiternal-aurora maintainer
Date: Fri, 03 Jul 2026 06:50:48 +0000
Message-ID: <537768.rc3518009090@nixpkgs.nixlore.dev>
In-Reply-To: <537768@nixpkgs.nixlore.dev>
References: <537768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537768#discussion_r3518009090
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -34,6 +34,8 @@
>  - `services.mysql` now sets `root@localhost` authentication to `auth_socket` when used with `mysql` or `percona-server`.
>    Existing deployments will also be adjusted if possible. See the [security advisory GHSA-6qxx-6rg8-c4p8](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-6qxx-6rg8-c4p8) for more information.
>  
> +- `gnat` and `gnatPackages` now use GNAT 15, instead of 13, matching the current default GCC version. They have also been set up to automatically follow gcc versions now.

Nit: the default gcc version might change during 26.11, I think, and maybe we'll then forget to update this.
