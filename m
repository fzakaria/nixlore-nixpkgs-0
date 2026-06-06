From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysnmplib: disable on python >=3.12
Date: Sat, 06 Jun 2026 12:03:54 +0000
Message-ID: <492283.c4638488536@nixpkgs.nixlore.dev>
In-Reply-To: <492283@nixpkgs.nixlore.dev>
References: <492283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492283#issuecomment-4638488536
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be fine with yanking it. The only reverse dependency is blocksat-cli owned by @prusnak.

Python 3.12 is fairly old, and we won't guarantee the package set keeps working at all cost.
