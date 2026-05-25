From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Mon, 25 May 2026 10:12:43 +0000
Message-ID: <492722.rc3297478084@nixpkgs.nixlore.dev>
In-Reply-To: <492722.rc3297093994@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.rc3297093994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3297478084
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -23,6 +23,8 @@
>    no longer sets `programs.pqos-wrapper.enable = true`
>    as the corresponding module has been deleted.
>  
> +- Default substituter URLs and keys for Guix (`services.guix.substituters.urls` and `services.guix.authorizedKeys` respectively) are now set in the module's config, making them of the same priority as user-defined values, and accessing `options.services.guix.substituters.urls.default` is no longer necessary.

it will not: there's no longer `options.services.guix.substituters.*.default` (suggested by the previous setup), so it'll error out

will fix the typo in the evening
