From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: disable reexec when using --store-path
Date: Fri, 02 Oct 2026 15:24:24 +0000
Message-ID: <567871.r5393578837@nixpkgs.nixlore.dev>
In-Reply-To: <567871@nixpkgs.nixlore.dev>
References: <567871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567871#pullrequestreview-5393578837
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This check should be moved to the `can_run` (and that variable should probably be renamed to `can_reexec` instead too).
