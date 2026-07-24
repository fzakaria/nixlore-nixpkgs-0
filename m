From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librevna: init at 1.6.5
Date: Fri, 24 Jul 2026 07:19:04 +0000
Message-ID: <538033.c5067204545@nixpkgs.nixlore.dev>
In-Reply-To: <538033@nixpkgs.nixlore.dev>
References: <538033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538033#issuecomment-5067204545
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - Include ``strictDeps = true;`` in the derivation.
> 
> - Add the [udev rules](https://github.com/NixOS/nixpkgs/pull/538033/changes#diff-b27f42d8ad49d21b8141ed7dfdf801dc020db1a62ba41e9c7d7b5d5c3e4e862bR49)
> 
> - Include a desktop entry for the application using ``desktopItems``.

I think my PR just doesn't add the entry with desktopItems. It strictDeps and udev rules are already covered. I'll update today.
