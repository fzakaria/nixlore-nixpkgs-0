From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiru: init at 6.6.0
Date: Tue, 09 Dec 2025 18:07:28 +0000
Message-ID: <467929.c3633580783@nixpkgs.nixlore.dev>
In-Reply-To: <467929@nixpkgs.nixlore.dev>
References: <467929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467929#issuecomment-3633580783
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I briefly looked into those security warnings, and seems like upstream made the choice to disable security features altogether.

Because of these: https://github.com/RockinChaos/Shiru/blob/10a71a9ac3bd168cc20b963436ffacd72e41575a/electron/src/main/app.js#L41 + https://github.com/RockinChaos/Shiru/blob/10a71a9ac3bd168cc20b963436ffacd72e41575a/electron/src/main/app.js#L252 I am not sure this would be allowed into nixpkgs without the "insecure" flag set to "true". But wait making that change until a maintainer comes along.

Furthermore I experience the following error when I hover the title of an anime in the list:
```
Watch video on YouTube
Error 153
Video player configuration error
```
