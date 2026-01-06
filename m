From: "Arian-D" <Arian-D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discordo: 0-unstable-2025-12-06 -> 0-unstable-2026-01-23
Date: Tue, 06 Jan 2026 23:50:52 +0000
Message-ID: <476153.c3716762692@nixpkgs.nixlore.dev>
In-Reply-To: <476153@nixpkgs.nixlore.dev>
References: <476153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476153#issuecomment-3716762692
X-GitHub-Login: Arian-D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @siphc,

I appreciate the change. I was not able to take a look until now.

I do see that discordo no longer requires xsel, but unfortunately golang.design/x/clipboard [does not support wayland](https://pkg.go.dev/golang.design/x/clipboard#section-readme:~:text=Wayland%20sessions%20are%20currently%20unsupported), which is why I'd assume `wl-paste` and `wl-copy` are hardcoded [here](https://github.com/ayn2op/discordo/blob/28857a9fb747d8ebaf939daad3efbee334d5fe0e/internal/clipboard/clipboard_linux.go).

Would you be able to add wl-clipboard back?

Thanks!
