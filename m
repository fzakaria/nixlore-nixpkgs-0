From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eden: add dependency for theming support
Date: Sat, 07 Mar 2026 08:40:09 +0000
Message-ID: <495267.c4015980141@nixpkgs.nixlore.dev>
In-Reply-To: <495267@nixpkgs.nixlore.dev>
References: <495267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495267#issuecomment-4015980141
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed plasma on my laptop and `eden` from nixpkgs respects its theme out of the box so it's probably an issue with your system setup. Check if your `QT_PLUGIN_PATH` points to the relevant plugins, e.g.,
```terminal
IFS=:; find -H $QT_PLUGIN_PATH -name KDEPlasmaPlatformTheme6.so
```
