From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Sat, 10 Jan 2026 01:40:45 +0000
Message-ID: <478539.rc2678137006@nixpkgs.nixlore.dev>
In-Reply-To: <478539.patch.27dd4344807c@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.patch.27dd4344807c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2678137006
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -166,6 +168,57 @@ There are several ways to tweak how Nix handles a package which has been marked
> [...]
> +  ];
> +}
> +```
> +
> +Matchers can match one or more of package name, problem name or problem kind.
> +If multiple conditions are present, all must be met to match.
> +If multiple matchers match a problem, then the highest severity handler will be chosen.
> +The current default value contains `{ kind = "removal"; handler = "error"; }`, meaning that people will be notified about package removals in advance.

`{ kind = "removal"; handler = "warn"; }` would also "notif[y] about package removals in advance", though. Why was "error" chosen over "warn" for this?
