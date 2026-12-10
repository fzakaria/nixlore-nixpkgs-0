From: "colin-small" <colin-small@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PACKAGENAME: COSMIC Desktop 1.12.0 has issues after updating from 1.11.0
Date: Thu, 10 Dec 2026 20:20:34 +0000
Message-ID: <600424.c7599255071@nixpkgs.nixlore.dev>
In-Reply-To: <600424@nixpkgs.nixlore.dev>
References: <600424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600424#issuecomment-7599255071
X-GitHub-Login: colin-small
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, I think I found the issue, at first I thought it was related to cosmic-settings, but after looking into the bundle files they are pointing to /usr/share, so the package now patches that, now it will probably be fixed

ok, I applied the update and it shows them now, but it is still behaving strange. The light themes seem to work when you click on them and set the wallpaper and even display the wallpapers, but the dark themes seem to partially work and only a couple display wallpapers etc.

https://github.com/user-attachments/assets/2da2d13e-9f06-4354-a08f-246aa915c1ab
