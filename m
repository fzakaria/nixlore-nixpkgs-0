From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zombietrackergps: move to by-name, cleanup
Date: Fri, 15 Aug 2025 01:39:27 +0000
Message-ID: <431086.c3190371872@nixpkgs.nixlore.dev>
In-Reply-To: <431086@nixpkgs.nixlore.dev>
References: <431086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431086#issuecomment-3190371872
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rebuild is due to the fact that `libsForQt5.wrapQtAppsHook` now appears once instead of twice.
