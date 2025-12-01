From: "gb-solis" <gb-solis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can't_type_accented_characters_(=C3=A1=C3=A9=C3=AD=C3=A3?= =?utf-8?q?=C3=B5=C3=B1...)_on_some_GTK_apps?=
Date: Mon, 01 Dec 2025 20:48:11 +0000
Message-ID: <464473.c3598764448@nixpkgs.nixlore.dev>
In-Reply-To: <464473@nixpkgs.nixlore.dev>
References: <464473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464473#issuecomment-3598764448
X-GitHub-Login: gb-solis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this problem after upgrading to NixOS 25.11, when using the "US international with dead keys layout", and I can confirm that configuring either `ibus` or `fcitx5` as input methods make the combining diacritics work again.

Unfortunately, pressing a dead key + `space` no longer inputs the standalone symbol (e.g., `'`, `"`, `` ` ``) as it used to do (and does on e.g., windows, as well), which is quite an annoyance. Having to press `shift` + `Alt Gr`+`'` to type quotes is a deal breaker.
