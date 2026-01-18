From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qcad: fix icon display with substituteInPlace and clean up redundant code
Date: Sun, 18 Jan 2026 11:42:16 +0000
Message-ID: <480937.rc2702345997@nixpkgs.nixlore.dev>
In-Reply-To: <480937@nixpkgs.nixlore.dev>
References: <480937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480937#discussion_r2702345997
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix

The icon names here are decided by us, not upstream. If the program itself does not depend on this path, we should align with the upstream instead of changing it ourselves. This is what I mentioned in your last PR.
