From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sat, 30 May 2026 21:07:30 +0000
Message-ID: <509450.rc3329324043@nixpkgs.nixlore.dev>
In-Reply-To: <509450.patch.a102251d665d@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.patch.a102251d665d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3329324043
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/state-revision.section.md b/nixos/doc/manual/development/state-revision.section.md
> @@ -0,0 +1,49 @@
> [...]
> +
> +(Note the name difference: the {option}`system.stateVersion` option, with a V,
> +takes a value that looks like "YY.MM".
> +A `stateRevision` option, with an R, takes a non-negative integer value.)
> +
> +Modules should also add the value of their `stateRevision` option to
> +`system.moduleStateRevisions."your.module.stateRevision"`, when the module is
> +enabled.

I like this, but having no consumer for this data is concerning.
How should this be tested?
Alternatively, could this be scoped to a followup PR, so that we can merge something with validated usage?
