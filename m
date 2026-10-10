From: "eaves-dropper" <eaves-dropper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: audacity: sets `GDK_BACKEND=x11` by default
Date: Sat, 10 Oct 2026 06:02:22 +0000
Message-ID: <562979.c6094459820@nixpkgs.nixlore.dev>
In-Reply-To: <562979@nixpkgs.nixlore.dev>
References: <562979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562979#issuecomment-6094459820
X-GitHub-Login: eaves-dropper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `Xwayland` is not an accepted value, I get a similar error as you if I try it.

that error I just gave you was from terminal, while trying to execute `GDK_BACKEND=wayland audacity` or `audacity`
but it running from my launcher, runs it perfectly. I think it always expects a `.desktop` file to run. Inside the `audacity.desktop` file `Exec` is set to `audacity %U`
