From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "signal-desktop: deprecate commandLineArgs override"
Date: Sat, 18 Apr 2026 17:51:46 +0000
Message-ID: <510420.c4274255904@nixpkgs.nixlore.dev>
In-Reply-To: <510420@nixpkgs.nixlore.dev>
References: <510420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510420#issuecomment-4274255904
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feature has maintenance cost – it complicated switching to `electronWrapHook` in https://github.com/NixOS/nixpkgs/pull/487711 which is why I started looking into deprecating it in the first place. Apart from verbosity, I'm not aware of any downsides of overriding `postInstall` with their own wrapper so it should be a suitable replacement.
