From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ci: typecheck github-script code
Date: Tue, 03 Feb 2026 16:02:26 +0000
Message-ID: <485846.rc2759820013@nixpkgs.nixlore.dev>
In-Reply-To: <485846.rc2751327372@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev> <485846.rc2751327372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846#discussion_r2759820013
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/supportedBranches.js b/ci/supportedBranches.js

Yes, I think I should delete this -- but instead of doing the "`nix-build` to run the tool thing that I have done, instead use `nix-shell` in the shebang to have the tool be runnable outside of Nix.
