From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: when uaing a VPN vivaldi appears to require a build dependency on a font served by a site that blocks or limits VPNs
Date: Thu, 26 Nov 2026 19:39:22 +0000
Message-ID: <593420.c7201822466@nixpkgs.nixlore.dev>
In-Reply-To: <593420@nixpkgs.nixlore.dev>
References: <593420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593420#issuecomment-7201822466
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It _is_ wrong-- archive.org isn't meant to handle the same kinds of loads as a package server, and it isn't expecting the sorts of weird build traffic you see either. It's a total whiff. The fonts either need to be packaged and served off of community architecture, refactored away, or replaced.
