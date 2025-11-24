From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Can't_type_accented_characters_(=C3=A1=C3=A9=C3=AD=C3=A3=C3=B5?= =?utf-8?q?=C3=B1...)_on_some_GTK_apps?=
Date: Mon, 24 Nov 2025 05:54:08 +0000
Message-ID: <464473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464473
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the title says, I can't input some characters (such as áéíõã ~ and others) after a recent update to my system nixpkgs version.

I am using the Portuguese keyboard, which, for all of these characters requires two keypresses (one for the accent and the second for the letter - so "é" would be typed as "´" + "e"). Before the update, the app would show an underline after pressing the first character, but now it doesn't show anything. After performing the sequence, only the second character is inserted (e.g. "e" instead of "é"). It's as if the app is not even registering the accent keypress.

I've tested this on some apps. For instance, Google Chrome, VS Code, and COSMIC Text Editor all still work. GNOME's Text Editor, GNOME's File Explorer, GNOME's Launcher Search bar, as well as ghostty, don't work. The results are the same when I test these apps on GNOME and COSMIC DE.

The most recent version of nixpkgs that I tested, and that still works, is 9da7f1c. On the other hand, de21549a840b is the earliest commit I was able to test that manifests this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464473
