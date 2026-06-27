From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bind: 9.20.24 -> 9.20.26, fix tests, enable structuredAttrs, adopt
Date: Sat, 27 Jun 2026 15:58:18 +0000
Message-ID: <536032.c4818958939@nixpkgs.nixlore.dev>
In-Reply-To: <536032@nixpkgs.nixlore.dev>
References: <536032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536032#issuecomment-4818958939
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those nixos tests cannot run on gha, but it's curious that bind itself indeed does not build on Darwin.

Edit: tried on a real Darwin machine a couple of times, and works like a charm, if anyone can validate as well :)
