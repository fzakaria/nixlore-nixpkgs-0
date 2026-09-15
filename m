From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avd-fw: init at 0.1
Date: Tue, 15 Sep 2026 16:22:33 +0000
Message-ID: <560770.c5683923396@nixpkgs.nixlore.dev>
In-Reply-To: <560770@nixpkgs.nixlore.dev>
References: <560770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560770#issuecomment-5683923396
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried that, but if we properly want to set `meta.platforms`, it breaks evaluation, as the firmware part of nixos automatically creates a child derivation somewhere that inherits it's meta.platforms.

How do you reproduce this? I want to fix this
