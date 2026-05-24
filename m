From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: fix build for x86_64-linux
Date: Sun, 24 May 2026 09:38:10 +0000
Message-ID: <522768.r4352099155@nixpkgs.nixlore.dev>
In-Reply-To: <522768@nixpkgs.nixlore.dev>
References: <522768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522768#pullrequestreview-4352099155
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This PR is required to make configurations with `environment.enableAllTerminfo = true` work (either x86_64 or aarch64!), so it would be nice to merge it before settling whether we want to drop termite.

For reference, here's the upstream change that removed `to_integral`: https://github.com/GNOME/vte/commit/407df0a3e0dadd4d0a258cbe2b5529953de85130 , so this is a fairly trivial fix.

Reviewed-by: neobrain <neobrain@users.noreply.github.com>
