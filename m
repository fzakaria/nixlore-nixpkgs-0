From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: corretto25: jspawnhelper missing executable bit
Date: Mon, 14 Sep 2026 07:28:40 +0000
Message-ID: <510605.c5660529634@nixpkgs.nixlore.dev>
In-Reply-To: <510605@nixpkgs.nixlore.dev>
References: <510605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510605#issuecomment-5660529634
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `nix-shell -I nixpkgs=https://github.com/rollf/nixpkgs/archive/corretto-updates.tar.gz -p corretto25 gradle_9 --run 'gradle --stacktrace --debug'` (from https://github.com/NixOS/nixpkgs/pull/560786, this PR does *not* update Corretto25) and this runs _fine_. 

I would think that something has changed in nixpkgs but then again, it should also work on `channel:nixos-unstable` 🤔.
