From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Equibop: Corrupt desktop icon on Plasma Desktop
Date: Fri, 23 Jan 2026 19:55:55 +0000
Message-ID: <453095.c3792112400@nixpkgs.nixlore.dev>
In-Reply-To: <453095@nixpkgs.nixlore.dev>
References: <453095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453095#issuecomment-3792112400
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only should we do this, but we should install `build/icon.svg` as `$out/share/icons/hicolor/scalable/apps/equibop.svg`, as per the spec, scalable icons(in vector format, like SVGs) should be used over fixed-size raster images when available. Since it's available, we may not even need to provide the sized icons, but we probably should for backwards compatibility.

Edit: This file only exists on version 3 equibop, so the package needs to be upgraded first.
