From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Thu, 20 Nov 2025 18:46:57 +0000
Message-ID: <461605.c3559546459@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3559546459
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just managed to pass `open-webui.passthru.tests` on top of #461021 by adding a pretty simple patch of open-webui's imports to the open-webui derivation. I'm not sure this sufficiently guarantees that open-webui actually _works_ when using it, though, so I'd definitely appreciate if any of the regular users of this package could test this: #463538.
