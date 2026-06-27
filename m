From: "akinomyoga" <akinomyoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blesh: No keyboard input after latest updates
Date: Sat, 27 Jun 2026 00:28:21 +0000
Message-ID: <535733.c4814327161@nixpkgs.nixlore.dev>
In-Reply-To: <535733@nixpkgs.nixlore.dev>
References: <535733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535733#issuecomment-4814327161
X-GitHub-Login: akinomyoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hibiday Thank you for your investigation. Could you identify the affecting patch? The change in `skip-readonly-runtime-dir.patch` makes sense, so I'd like to pick this up in the upstream ble.sh. However, before that, I'd like to know whether it possibly causes ~~a cache issue~~ an issue with the runtime directory.
