From: "manuelVo" <manuelVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eden: add dependency for theming support
Date: Sat, 07 Mar 2026 16:26:30 +0000
Message-ID: <495267.c4016853613@nixpkgs.nixlore.dev>
In-Reply-To: <495267@nixpkgs.nixlore.dev>
References: <495267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495267#issuecomment-4016853613
X-GitHub-Login: manuelVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
IFS=:; find -H $QT_PLUGIN_PATH -name KDEPlasmaPlatformTheme6.so
```

won't find anything on my machine, even tough `KDEPlasmaPlatformTheme6.so` is present in the nix store (even after a through GC), so I guess this is migth indeed be a system configuration issue? It strikes me as odd, as I'd expect `	services.desktopManager.plasma6.enable = true;` to do the necessary setup. In any case it seems this PR isn't helpful, so I'm going to close it.
