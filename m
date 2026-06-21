From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: 1.60.0 -> 1.61.0
Date: Sun, 21 Jun 2026 02:41:42 +0000
Message-ID: <533464.c4760698574@nixpkgs.nixlore.dev>
In-Reply-To: <533464@nixpkgs.nixlore.dev>
References: <533464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533464#issuecomment-4760698574
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azaleacolburn it's not that simple, you need to use this update script https://github.com/NixOS/nixpkgs/blob/6d647950e50e3ea0702048d039e0446cba52fe34/pkgs/development/web/playwright/update.sh to bump  all playwright dependencies at once. The python package is still not updated so we need to wait for it.
