From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: init at 3.0.6
Date: Mon, 11 May 2026 23:30:59 +0000
Message-ID: <504660.c4425993381@nixpkgs.nixlore.dev>
In-Reply-To: <504660@nixpkgs.nixlore.dev>
References: <504660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504660#issuecomment-4425993381
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   preFixup = ''
>     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>   '';
> ```

> ```nix
>   dontWrapGApps = true;
> ```
> 

Added both and amended.

> you may also remove pytest-sugar, it is only for pretty printing

Removed and amended.
