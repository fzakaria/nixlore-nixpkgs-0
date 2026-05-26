From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Tue, 26 May 2026 15:52:39 +0000
Message-ID: <492722.rc3305069258@nixpkgs.nixlore.dev>
In-Reply-To: <492722.rc3297093994@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.rc3297093994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3305069258
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -23,6 +23,8 @@
>    no longer sets `programs.pqos-wrapper.enable = true`
>    as the corresponding module has been deleted.
>  
> +- Default substituter URLs and keys for Guix (`services.guix.substituters.urls` and `services.guix.authorizedKeys` respectively) are now set in the module's config, making them of the same priority as user-defined values, and accessing `options.services.guix.substituters.urls.default` is no longer necessary.

I totally understand the change and the motivation of this PR.

My point is this can be implemented in a **backward-compatible** way by adding `default = [ ];`.  There seems to be miscommunication somehow: you seem to fail to get that.

Anyway, I have made it clear that this comment is not blocking.  So feel free to ignore it.
