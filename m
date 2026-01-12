From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jj-fzf
Date: Mon, 12 Jan 2026 21:45:24 +0000
Message-ID: <479498.c3740633169@nixpkgs.nixlore.dev>
In-Reply-To: <479498@nixpkgs.nixlore.dev>
References: <479498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479498#issuecomment-3740633169
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the jj 0.37.0 release notes:

The template alias format_short_change_id_with_hidden_and_divergent_info(commit)
has been replaced by format_short_change_id_with_change_offset(commit).

Looks like unstable has picked up this version (0.37.0):

 nix search nixpkgs jujutsu
* legacyPackages.aarch64-darwin.jujutsu (0.37.0)
  Git-compatible DVCS that is both simple and powerful
