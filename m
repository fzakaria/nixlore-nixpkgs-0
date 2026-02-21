From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $out/share/pixmaps isn't in line with freedesktop specification
Date: Sat, 21 Feb 2026 13:08:23 +0000
Message-ID: <428824.c3938754964@nixpkgs.nixlore.dev>
In-Reply-To: <428824@nixpkgs.nixlore.dev>
References: <428824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428824#issuecomment-3938754964
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the current `hicolor-icon-theme` explicit specifies a list of search paths for sizes up to 512x512, so other sizes will not be picked up.

Reference: https://gitlab.freedesktop.org/xdg/default-icon-theme/-/blob/v0.18/index.theme
