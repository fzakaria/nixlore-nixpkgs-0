From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape: 1.4.2 -> 1.4.3
Date: Sun, 28 Dec 2025 19:38:41 +0000
Message-ID: <474870.c3694988817@nixpkgs.nixlore.dev>
In-Reply-To: <474870@nixpkgs.nixlore.dev>
References: <474870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474870#issuecomment-3694988817
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I removed the poppler patches because they failed building and honstly don't know what they were for.

They were required for inkscape ≤ 1.4.2 to build with latest version of poppler. They were merged into 1.4.3 so removing them is correct.
