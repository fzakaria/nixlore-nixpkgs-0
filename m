From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: fix desktop icon & window title
Date: Sun, 08 Feb 2026 18:56:19 +0000
Message-ID: <486900.c3867974001@nixpkgs.nixlore.dev>
In-Reply-To: <486900@nixpkgs.nixlore.dev>
References: <486900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486900#issuecomment-3867974001
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the nixosTest, I'm now able to reproduce it in the VM. But your suggested patch of using `QGuiApplication::setDesktopFileName` _still_ logs the warning for me 😖 adding a `qDebug()` like

Yep, you're right. I can reproduce the warning with my patch as well. 🫠

> I don't know why I'm not getting the warning on my main machine with opentrack, but I do see it for `jellyfin-desktop --log-level warn`, obs-studio's `obs`, and `easyeffects`.
> 
> Searching for this warning on GitHub leads to a few interesting discussions/approaches e.g. [Akaflieg-Freiburg/enroute@accea96](https://github.com/Akaflieg-Freiburg/enroute/commit/accea9662caebc1c87393048e17f855944542718)

Alright, so since this warning seems to be quite common among different Qt applications and doesn't seem to cause any other problems from what I can see, I'm not sure it's useful to dig even deeper in the scope of this PR. But I guess it was worth a try, so thanks for your effort! :)

The PR title editing issue is probably https://github.com/orgs/community/discussions/186398 btw.
