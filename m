From: "rachalaraj" <rachalaraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibata-caelestia: init at 0-unstable-2026-09-05
Date: Sun, 27 Sep 2026 15:01:24 +0000
Message-ID: <564814.c5856993142@nixpkgs.nixlore.dev>
In-Reply-To: <564814@nixpkgs.nixlore.dev>
References: <564814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564814#issuecomment-5856993142
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike upstream `bibata-cursors` which builds and ships static, pre-compiled cursor themes in fixed colorways (Classic, Amber, Ice), `Bibata-Caelestia` is a dynamic cursor generator developed by @dim-ghub for the Caelestia desktop ecosystem.

Specifically:
- **Runtime recoloring**: It installs a CLI utility (`bibata-caelestia-builder`) and SVG templates. In Caelestia, `caelestia-cli` calls this builder dynamically to recolor the cursor theme on the fly to match the user's active Material You wallpaper palette.
- **Hyprcursor format**: It generates native `hyprcursor` themes with proper manifests in addition to standard XCursor formats.
- **Tooling pipeline**: It replaces the upstream build pipeline with a custom Python/Cairo/librsvg generator designed specifically to be called on-demand by the desktop environment.
