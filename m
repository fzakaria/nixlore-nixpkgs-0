From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throttled: add dbus-next as a dependency to throttled.py
Date: Sun, 12 Jul 2026 13:36:33 +0000
Message-ID: <540092.c4951375700@nixpkgs.nixlore.dev>
In-Reply-To: <540092@nixpkgs.nixlore.dev>
References: <540092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540092#issuecomment-4951375700
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some context: 
* https://github.com/NixOS/nixpkgs/pull/536023
* https://github.com/NixOS/nixpkgs/issues/539365
* https://github.com/NixOS/nixpkgs/pull/538768
* https://github.com/NixOS/nixpkgs/pull/540564

Right now the breakage is reverted, and the bump is blocked due to [the release being a pre-release](https://github.com/erpalma/throttled/releases/tag/v0.12). At some point throttled would need a bump however, would would you be interested in trying your hand at this once the new release is stable?
