From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Wed, 03 Sep 2025 08:54:00 +0000
Message-ID: <437197.rc2318281295@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2318205298@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2318205298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2318281295
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

These labels are set based on the changed files and configured in `./github/labeler.yml`. None of the files touched here are emacs specific, so the label will be removed on every push.

CI is not able to detect that a label was manually added and keep it that way.
