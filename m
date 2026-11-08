From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: fix Qt plugin path lookup
Date: Sun, 08 Nov 2026 09:00:06 +0000
Message-ID: <584621.c6719555181@nixpkgs.nixlore.dev>
In-Reply-To: <584621@nixpkgs.nixlore.dev>
References: <584621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584621#issuecomment-6719555181
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will plasma integration even work if the base system is from the stable channel, but brave comes from the unstable channel (with unstable kde dependencies)?

I agree that built-in qt plugins should have priority; however, that qt/kde stuff should probably be conditional
