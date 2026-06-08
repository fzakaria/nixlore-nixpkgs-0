From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add support for setting wireless regdom
Date: Mon, 08 Jun 2026 17:14:50 +0000
Message-ID: <528908.c4651511448@nixpkgs.nixlore.dev>
In-Reply-To: <528908@nixpkgs.nixlore.dev>
References: <528908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528908#issuecomment-4651511448
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NO-IR stands for "no initiate radiation", you can't transmit on that channel, but of course you can receive the beacon frames! It would be nonsense otherwise.

yes, that is what i said? you need at least NO-IR to receive anything. if a channel isn't enabled at all, you'd be receiving nothing at all.
