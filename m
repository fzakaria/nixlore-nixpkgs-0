From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can't_type_accented_characters_(=C3=A1=C3=A9=C3=AD=C3=A3?= =?utf-8?q?=C3=B5=C3=B1...)_on_some_GTK_apps?=
Date: Wed, 03 Dec 2025 20:45:40 +0000
Message-ID: <464473.c3608772089@nixpkgs.nixlore.dev>
In-Reply-To: <464473@nixpkgs.nixlore.dev>
References: <464473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464473#issuecomment-3608772089
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I fix Ghostty while keeping my custom layout for all other apps?

Implement the custom layout using ibus, or fcitx5, or such.
Alternatively you can try the `GTK_IM_MODULE=simple` mentioned in the release notes, but I'm not sure if there are other implications of the envvar.
