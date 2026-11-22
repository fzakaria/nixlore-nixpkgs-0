From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/paperless: fix nginx defaulting to the name of the upstream for the Host header
Date: Sun, 22 Nov 2026 22:16:22 +0000
Message-ID: <591575.c7086687951@nixpkgs.nixlore.dev>
In-Reply-To: <591575@nixpkgs.nixlore.dev>
References: <591575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591575#issuecomment-7086687951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grrr, you can recommendedProxySettings per location, not per virtualHost, but the search is just broken and you cannot search for that unless you want to see every service wrappin the virtualhost.

https://search.nixos.org/options?channel=unstable&query=services.nginx.*.locations.*.recommendedProxySettings&type=options

https://search.nixos.org/options?channel=unstable&query=recommendedProxySettings&type=options
