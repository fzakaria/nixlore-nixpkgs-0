From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] vscode: add hicolor icon
Date: Sun, 28 Dec 2025 19:30:37 +0000
Message-ID: <474772.c3694982278@nixpkgs.nixlore.dev>
In-Reply-To: <474772@nixpkgs.nixlore.dev>
References: <474772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474772#issuecomment-3694982278
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this meet the [criteria for a backport](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases)?  The blast radius of this change is fairly large relative to its functionality.

Note that vscode is at 1.106.2 on 25.11 and 1.107.1 on unstable. We don't push releases every time vscode changes, why should we push a cosmetic, non-security change and make stable branch people pay the price?
