From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: fix darwin build
Date: Tue, 03 Feb 2026 02:41:57 +0000
Message-ID: <486275.c3838684934@nixpkgs.nixlore.dev>
In-Reply-To: <486275@nixpkgs.nixlore.dev>
References: <486275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486275#issuecomment-3838684934
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream PR https://github.com/element-hq/element-desktop/pull/2791 introduces a dependency on `actool` from Xcode.

Using `xcbuild` may not be sufficient to address this issue. Perhaps we should suggest that upstream pre-generate `Assets.car`, following an approach like https://www.hendrik-erz.de/post/supporting-liquid-glass-icons-in-apps-without-xcode.
