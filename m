From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.114.0 -> 0.115.0
Date: Tue, 17 Mar 2026 15:36:00 +0000
Message-ID: <500551.rc2947686964@nixpkgs.nixlore.dev>
In-Reply-To: <500551.patch.cc1b34188648@nixpkgs.nixlore.dev>
References: <500551@nixpkgs.nixlore.dev> <500551.patch.cc1b34188648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500551#discussion_r2947686964
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix

```suggestion
        "--use-github-releases"
        "--version-regex"
```
The auto update script seems to [be](https://nixpkgs-update-logs.nix-community.org/codex/) [failing](https://nixpkgs-update-logs.nix-community.org/codex/2026-03-15.log) because the release atom feed is incomplete; using github's release api may (or may not) resolve the issue.

See e.g. the log here: https://nixpkgs-update-logs.nix-community.org/codex/2026-03-15.log
