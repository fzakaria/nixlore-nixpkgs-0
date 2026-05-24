From: "jelemux" <jelemux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: firmware updater can not update steam controller (2026)
Date: Sun, 24 May 2026 20:33:08 +0000
Message-ID: <518150.c4529889003@nixpkgs.nixlore.dev>
In-Reply-To: <518150@nixpkgs.nixlore.dev>
References: <518150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518150#issuecomment-4529889003
X-GitHub-Login: jelemux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI, I just tried this and it very likely bricked my steam controller.

So, I just managed to unbrick both my puck and controller:
I first updated Steam, just to make sure I got any fixes.
If you run `steam -dev`, under Settings, there should be a _Developer_ section. There, under _Hardware Updates_, is the option to _Update all devices now_. However, it was only recognizing my controller and puck when running Steam with `steam-run` like @SirAlienTheGreat suggested. So the full command was `steam-run steam -dev`.
