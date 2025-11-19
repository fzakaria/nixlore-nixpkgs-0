From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [25.05] {electron-source.electron_39,electron_39-bin,electron-chromedriver_39}: init at 39.2.3, electron-{source,bin,chromedriver}: updates
Date: Wed, 19 Nov 2025 12:13:21 +0000
Message-ID: <462845.c3552368978@nixpkgs.nixlore.dev>
In-Reply-To: <462845@nixpkgs.nixlore.dev>
References: <462845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462845#issuecomment-3552368978
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used an entire VM (using a slightly modified version of the gnome VM test), and electron 39 doesn't seem to open a GUI there either. Netron with Electron 36 does work - so I assume there might be some breakage with Electron 39 on stable.

@teutat3s, can you check another electron 39 app on stable?
