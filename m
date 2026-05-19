From: "d-r-a-b" <d-r-a-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] command-not-found: don't require lib.mkForce to set dbPath
Date: Tue, 19 May 2026 14:18:36 +0000
Message-ID: <517324.rc3267011589@nixpkgs.nixlore.dev>
In-Reply-To: <517324.rc3263405874@nixpkgs.nixlore.dev>
References: <517324@nixpkgs.nixlore.dev> <517324.rc3263405874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517324#discussion_r3267011589
X-GitHub-Login: d-r-a-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix

Thanks for commenting. I don't mind trying, but it's worth pointing out that this is starting to go beyond the purpose of the PR, which was just to fix a behavioral change/regression caused by someone else's recent changes to the `command-not-found` module. You are proposing changes in lines that I did not touch. I would prefer to avoid a ton of bikeshedding if possible, although again I'll see what I can do here. I'm not really sure where the review for the previous  `command-not-found` changes would have been so that I could better understand how they came to be. 

If I can figure out how, I'll probably also try to rebase this against `nixos-unstable` instead of `master` since this is starting to get annoying to pull into my config; I'm not sure how much noise that may generate for people on this thread and apologies in advance.

Making commits against `master` was my mistake when I thought it wouldn't take long to get this sort of PR merged. As it's my first-time contribution I really didn't realize how much of a slog this would be. Tbf, there are 11,000 other PRs at this time, so I understand this not being a priority for any person with merge access. Sorry if I'm doing anything weird; I am not professionally trained in comp-sci (technical training only in using programming languages to achieve tasks - i.e. data analysis, modeling, etc) so I'm sure I'll make some mistakes.
