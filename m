From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: COSMIC - Wallpaper page in `cosmic-settings` is black
Date: Wed, 22 Jul 2026 17:57:49 +0000
Message-ID: <508831.c5049607123@nixpkgs.nixlore.dev>
In-Reply-To: <508831@nixpkgs.nixlore.dev>
References: <508831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508831#issuecomment-5049607123
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @neobrain , I think the real issue that @nyabinary is experiencing is the lack of default wallpapers provided byy `cosmic-wallpapers` like this

https://github.com/user-attachments/assets/1846b8d7-a8af-4598-a083-2168b8625f3d

As it was mentiones before, this issue should have been fixed by https://github.com/pop-os/cosmic-settings/pull/1960 , and it did for me, but it's weird it didn't for nyabinary.

Maybe we could get some logs from cosmic-settings and cosmic-settings-daemon?
