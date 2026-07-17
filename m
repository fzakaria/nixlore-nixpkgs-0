From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chatterino2: incorrect WM class on GNOME Wayland
Date: Fri, 17 Jul 2026 16:57:16 +0000
Message-ID: <542967.c5005544002@nixpkgs.nixlore.dev>
In-Reply-To: <542967@nixpkgs.nixlore.dev>
References: <542967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542967#issuecomment-5005544002
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think our wrapper breaks qt's automatic appid logic
https://github.com/qt/qtbase/blob/f3f9e621212688fc6e580c5a4b39b9c7b87603ee/src/plugins/platforms/wayland/qwaylandwindow.cpp#L163-L176

I opened an upstream PR to fix this
