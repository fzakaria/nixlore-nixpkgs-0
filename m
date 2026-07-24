From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Fri, 24 Jul 2026 07:01:35 +0000
Message-ID: <537215.c5067066717@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5067066717
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minegameYTB +1 from me on adding @diwangs — they already volunteered upthread, and their nixpkgs-unstable + GNOME Wayland setup complements my 26.05 one nicely for coverage.

One practical note so we don't repeat the eval breakage my entry caused: `diwangs` isn't in `maintainer-list.nix` yet (checked against master today). The clean order is the same as for me — @diwangs opens their own self-add PR to `maintainer-list.nix` (per convention it should be authored by the person being added), and this PR lists them in `meta.maintainers` once that lands. Adding them here first would turn eval red again.

Status on my side: #545005 is still open (CI green, one approval). Once it merges, a rebase here brings eval back to green.
