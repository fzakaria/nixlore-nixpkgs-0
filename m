From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.ukiyo: 0-unstable-2026-01-29 -> 0-unstable-2026-02-02
Date: Fri, 13 Feb 2026 13:56:43 +0000
Message-ID: <490118.rc2804353089@nixpkgs.nixlore.dev>
In-Reply-To: <490118.patch.0354a6ad80c2@nixpkgs.nixlore.dev>
References: <490118@nixpkgs.nixlore.dev> <490118.patch.0354a6ad80c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490118#discussion_r2804353089
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -425,12 +425,12 @@ in
>  
>    ukiyo = mkTmuxPlugin {
>      pluginName = "ukiyo";
> -    version = "0-unstable-2026-01-30";
> +    version = "0-unstable-2026-02-02";

The PR title states the old version was "0-unstable-2026-01-29", but the diff shows it was actually "0-unstable-2026-01-30". There is a discrepancy between the PR title and the actual code change.
