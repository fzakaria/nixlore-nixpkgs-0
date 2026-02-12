From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: use wrapper instead of symlink for bin on darwin
Date: Thu, 12 Feb 2026 02:32:46 +0000
Message-ID: <489364.c3888334568@nixpkgs.nixlore.dev>
In-Reply-To: <489364@nixpkgs.nixlore.dev>
References: <489364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489364#issuecomment-3888334568
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change does not modify any existing data, so it won't cause data loss.

However, if the user previously ran Cinny via `$out/bin/cinny`, they may need to manually migrate their data. In practice, most users will launch it from the app bundle, so this shouldn't affect them.
