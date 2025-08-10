From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: update to qt6, make qt optional
Date: Sun, 10 Aug 2025 04:17:14 +0000
Message-ID: <432411.c3172353716@nixpkgs.nixlore.dev>
In-Reply-To: <432411@nixpkgs.nixlore.dev>
References: <432411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432411#issuecomment-3172353716
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue** (blocking): Qt5 software is deprecated

- https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2505.section.md#other-notable-changes-sec-nixpkgs-release-2505-notable-changes

> Plasma 5 and Qt 5 based versions of associated software are deprecated in NixOS 25.05, and will be removed in NixOS 25.11. Users are encouraged to upgrade to Plasma 6.

Plasma 5 is not a target anymore, so the additional `fex-qt5` cannot be included.
