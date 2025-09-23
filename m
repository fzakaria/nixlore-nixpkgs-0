From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.hostapd: add assertions and warnings to detect conflict with `networking.wireless.iwd` or `networking.wireless`
Date: Tue, 23 Sep 2025 14:17:59 +0000
Message-ID: <440932.c3324221359@nixpkgs.nixlore.dev>
In-Reply-To: <440932@nixpkgs.nixlore.dev>
References: <440932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440932#issuecomment-3324221359
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I think yours is a valid use case: the iwd assertion should also be made a warning. @6543 can you do a PR?
