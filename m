From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/resolved: incomplete option mapping and removed "extraConfig"
Date: Fri, 29 May 2026 01:50:29 +0000
Message-ID: <525388.c4569794350@nixpkgs.nixlore.dev>
In-Reply-To: <525388@nixpkgs.nixlore.dev>
References: <525388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525388#issuecomment-4569794350
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're still supported, just... use them via `services.resolved.settings.Resolve.MulticastDNS` and so on. That's the entire point of RFC 52-style settings.

https://search.nixos.org/options?channel=26.05&query=resolved.#show=option%253Aservices.resolved.settings.Resolve
