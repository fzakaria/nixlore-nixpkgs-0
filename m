From: "mreichardt95" <mreichardt95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awakened-poe-trade: switch to finalAttrs and appimageTools.wrapType2
Date: Wed, 09 Dec 2026 17:52:49 +0000
Message-ID: <591813.c7560629113@nixpkgs.nixlore.dev>
In-Reply-To: <591813@nixpkgs.nixlore.dev>
References: <591813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591813#issuecomment-7560629113
X-GitHub-Login: mreichardt95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unfortunate situation with this package is that it currently only supports Electron 40 fully.  Which is the version the AppImage bundles.
There is no clear timeline if or when the app will support a newer electron version (see e.g.: https://github.com/SnosMe/awakened-poe-trade/issues/1970)
