From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost: add .patch files for user limit and banner removal
Date: Mon, 25 May 2026 03:09:22 +0000
Message-ID: <522925.c4531187049@nixpkgs.nixlore.dev>
In-Reply-To: <522925@nixpkgs.nixlore.dev>
References: <522925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522925#issuecomment-4531187049
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW all the automated bumps run mattermost.tests which includes the NixOS tests, which ought to be enough to catch regressions. I'd be more inclined to make the Free Edition badge and this independently controllable so we have the option to not bomb out the whole build if we fail to apply UI changes
