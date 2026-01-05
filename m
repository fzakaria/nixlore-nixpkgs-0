From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk3: Any gtk3 built program is glitchy
Date: Mon, 05 Jan 2026 03:12:40 +0000
Message-ID: <476995.c3708795565@nixpkgs.nixlore.dev>
In-Reply-To: <476995@nixpkgs.nixlore.dev>
References: <476995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476995#issuecomment-3708795565
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`GSK_RENDERER` was only introduced in GTK 4, where the rendering has been completely rewritten from GTK 3.

You could try running demos from `pkgs.gtk3.dev` from an older revision of Nixpkgs. But GTK 3 is in maintenance mode these days so I do not think the regression there is very likely.
