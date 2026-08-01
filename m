From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Sat, 01 Aug 2026 22:31:56 +0000
Message-ID: <510342.rc3696810079@nixpkgs.nixlore.dev>
In-Reply-To: <510342.rc3653573296@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.rc3653573296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3696810079
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/userborn-import-legacy/src/main.rs b/pkgs/by-name/us/userborn-import-legacy/src/main.rs
> @@ -0,0 +1,346 @@
> [...]
> +
> +/// Populate `previous-userborn.json` from `declarative-{users,groups}`.
> +///
> +/// Under `mutableUsers`, userborn diffs the current config against the
> +/// previous one to decide which entries to lock/drain vs leave alone.
> +/// Without a previous config on the first run, formerly-declarative users
> +/// dropped in the same switch would be treated as imperative and left
> +/// enabled. Translate the perl script's declarative-{users,groups} into

I see, makes sense. Let's keep it then.
