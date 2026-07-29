From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomuks-desktop: init at 26.07
Date: Wed, 29 Jul 2026 10:09:01 +0000
Message-ID: <543940.c5116265359@nixpkgs.nixlore.dev>
In-Reply-To: <543940@nixpkgs.nixlore.dev>
References: <543940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543940#issuecomment-5116265359
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested with the latest commit yet, but changes are so minimal that I doubt this could have caused a regression.

Maybe the issue is that I (we?) have run `gomuks{,-web}` before this package and everything was already setup so a newer version of `electron` was not required.

I will try to reproduce the bug later today (CEST), but I'm guessing, as you suggest, and contrarily to our primary assumption, that we may need to pin electron to a newer version, contrarily to the choice that was made in the beginning.

Do you have the bug if you override `gomuks-desktop.override { electron = pkgs.electron_42; }` ?
