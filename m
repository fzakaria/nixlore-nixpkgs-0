From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MakeMKV: does not launch with application icon
Date: Wed, 04 Feb 2026 11:17:41 +0000
Message-ID: <481571.c3846845441@nixpkgs.nixlore.dev>
In-Reply-To: <481571@nixpkgs.nixlore.dev>
References: <481571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481571#issuecomment-3846845441
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GUI code seems to be correct...? Looks like bitmaps get embedded within the app at compile time from `makemkvgui/bin/image_data.bin` and then it does some stuff a startup to extract them and use them as icons. I have no reason to think that that data would be corrupted, and the images are immediately passed to `setWindowIcon`, which I believe comes from QT somewhere. Idk this has just made me more confused.
