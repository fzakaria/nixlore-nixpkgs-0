From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plausible: re-add declarative admin user creation (secure initial deployment)
Date: Mon, 15 Jun 2026 09:11:34 +0000
Message-ID: <531040.c4706324633@nixpkgs.nixlore.dev>
In-Reply-To: <531040@nixpkgs.nixlore.dev>
References: <531040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531040#issuecomment-4706324633
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff lgtm and tests pass (i have not tried this on my deployment yet)

> @stepbrobd from https://github.com/NixOS/nixpkgs/pull/531121: Would you be up for joining as maintainer?

probably not. this is just a one time thing for me (to not get hacked) and i'm currently in the process of removing plausible and switching to https://github.com/swetrix/swetrix (im packaging it and writing the module in my own repo atm but will upstream after testing) which i think suites better for me (plausible dont have OIDC and they rejected patch(es) from contributors)
