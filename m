From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Sun, 01 Mar 2026 01:55:20 +0000
Message-ID: <493446.c3978838695@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3978838695
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still getting wake ups. :-(

Occasionally during the wake up the "ModemManager-restart-after-resume" service logs errors starting ModemManager. Oh, looks like this is because it decided to sleep while still starting ModemManager and was trying to stop it at the same time as it was still initializing. Next wake up it worked fine.
