From: "dbeckwith" <dbeckwith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox: tray icon not working
Date: Tue, 05 Aug 2025 14:10:00 +0000
Message-ID: <431176.c3155399925@nixpkgs.nixlore.dev>
In-Reply-To: <431176@nixpkgs.nixlore.dev>
References: <431176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431176#issuecomment-3155399925
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I didn't realize at first that I have a custom systemd unit for Dropbox which may be causing this, since it seems that starting `dropbox` directly from the command-line does show the tray icon.
