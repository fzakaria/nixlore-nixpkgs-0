From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: support multiple instances
Date: Tue, 04 Aug 2026 04:47:54 +0000
Message-ID: <548831.c5174728662@nixpkgs.nixlore.dev>
In-Reply-To: <548831@nixpkgs.nixlore.dev>
References: <548831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548831#issuecomment-5174728662
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the other comments. I also think this is outside the scope of this module,  because basically everything living under `services.*` is not meant to support multiple instances of the same service (unless the software itself supports it out of the box).
