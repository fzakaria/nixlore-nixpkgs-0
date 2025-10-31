From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefer-remote-fetch: use override instead of knowledge of build helper internals
Date: Fri, 31 Oct 2025 19:06:36 +0000
Message-ID: <457313.c3474535731@nixpkgs.nixlore.dev>
In-Reply-To: <457313@nixpkgs.nixlore.dev>
References: <457313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457313#issuecomment-3474535731
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am wondering if setting `preferLocalBuild` for these is worth it at all…

I take no position on the overlay. Shipping this sort of overlay without any tests and with the current implementation seems unwise... and these aren't the only fetchers with `preferLocalBuild = true`. Personally, I'd be very open to dropping this overlay.

But if it's here, it shouldn't grub around like it currently does.
