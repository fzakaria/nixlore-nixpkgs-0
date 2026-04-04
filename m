From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protontricks: Returned empty string
Date: Sat, 04 Apr 2026 09:01:39 +0000
Message-ID: <503592.c4186801462@nixpkgs.nixlore.dev>
In-Reply-To: <503592@nixpkgs.nixlore.dev>
References: <503592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503592#issuecomment-4186801462
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue with proton-ge and proton experimental from steam:

`warning: /home/niva/.cache/protontricks/proton/GE-Proton/bin/wine cmd.exe /c echo '%AppData%' returned empty string, error message "fsync: up and running."`

Setting it to proton 10 in steam allowed protontricks to work again.
