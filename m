From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libparse-python: init at 0-unstable-2025-12-15
Date: Fri, 19 Dec 2025 16:20:58 +0000
Message-ID: <471693.rc2635600091@nixpkgs.nixlore.dev>
In-Reply-To: <471693.rc2634390640@nixpkgs.nixlore.dev>
References: <471693@nixpkgs.nixlore.dev> <471693.rc2634390640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471693#discussion_r2635600091
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix

That PR is from me. :) I rebased on top of this because libparse-python depends on a header file introduced after yosys 0.55. My plan was to wait until this PR is merged and then rebase this PR to master. If there is a better way let me know.
