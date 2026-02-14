From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: remove dependency on services.displayManager
Date: Sat, 14 Feb 2026 14:50:41 +0000
Message-ID: <489812.c3902022126@nixpkgs.nixlore.dev>
In-Reply-To: <489812@nixpkgs.nixlore.dev>
References: <489812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489812#issuecomment-3902022126
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @different-name now I can't make my displayManager to autologin to UWSM session...

https://github.com/NixOS/nixpkgs/pull/480050 removed the ability to use `services.displayManager` with UWSM - all this PR does is restore the functionality of the UWSM module

I'm not an expert on this topic, you'd be best off talking to @K900 or making a comment on that PR or https://github.com/NixOS/nixpkgs/pull/484015
