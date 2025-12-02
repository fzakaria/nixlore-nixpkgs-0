From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can't_type_accented_characters_(=C3=A1=C3=A9=C3=AD=C3=A3?= =?utf-8?q?=C3=B5=C3=B1...)_on_some_GTK_apps?=
Date: Tue, 02 Dec 2025 07:27:18 +0000
Message-ID: <464473.c3600596447@nixpkgs.nixlore.dev>
In-Reply-To: <464473@nixpkgs.nixlore.dev>
References: <464473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464473#issuecomment-3600596447
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding ibus did fix the issue.
> 
> i18n.inputMethod = {
>   enable = true;
>   type = "ibus";
> };
> 

I did this and activated the IBus Virtual Keyboard in the System Settings (dead keys on Ghostty are fixed) but now I don't have access to my custom keyboard layout in other applications besides GTK ones like Ghostty. (I'm using KDE Plasma)

How can I fix Ghostty while keeping my custom layout for all other apps?

EDIT: it seems dead keys remain fixed even if I then disable The IBus virtual keyboard, and I recover the normal behavior for other apps. Not sure if it'll persist through a reboot but for now it seems ok?
