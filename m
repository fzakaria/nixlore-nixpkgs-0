From: "tb148" <tb148@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.oxygen: oxygen-demo5 crashes
Date: Thu, 13 Aug 2026 15:44:04 +0000
Message-ID: <552327.c5282693918@nixpkgs.nixlore.dev>
In-Reply-To: <552327@nixpkgs.nixlore.dev>
References: <552327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552327#issuecomment-5282693918
X-GitHub-Login: tb148
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The qt5 output is only used for the actual style plugin, the applications are not guaranteed to work whatsoever.

The style plugin doesn't work for me, either. If I set `QT_STYLE_OVERRIDE` to `Oxygen` and run `qt5ct`, it crashes too.
