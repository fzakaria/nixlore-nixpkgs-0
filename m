From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: nixpkgs ships unstable version
Date: Mon, 14 Sep 2026 17:42:39 +0000
Message-ID: <563105.c5668170547@nixpkgs.nixlore.dev>
In-Reply-To: <563105@nixpkgs.nixlore.dev>
References: <563105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563105#issuecomment-5668170547
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> KDE itself ships Krita 5.3.3 on FlatHub and not 6.0.3. Their [download page](https://krita.org/en/download/) suggest 5.3.3. So, I think shipping Krita 6 is against the developer's intent.
> 
> As of reporting bug, I [did it](https://bugs.kde.org/show_bug.cgi?id=518382) back in March. But the progress is slow.

Can confirm what iedame said. Krita team's resource is very limited so they unfortunately haven't complete Qt6 migration yet, when many dependencies have already been dropped from nixpkgs. Also the team technically don't support non-appimage user and people who are on Qt6. I remember new font tool was buggy with Qt6, not sure if your bug is related to that.
