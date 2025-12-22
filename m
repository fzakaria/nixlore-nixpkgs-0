From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: missing icon in desktop environment
Date: Mon, 22 Dec 2025 22:43:30 +0000
Message-ID: <473275.c3684440858@nixpkgs.nixlore.dev>
In-Reply-To: <473275@nixpkgs.nixlore.dev>
References: <473275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473275#issuecomment-3684440858
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The file structure seem good too.
> 
> The desktop file seemed fine to me, but I wasn't sure about the icon location in the nix store path: `result/share/icons/hicolor/scalable/apps/com.usebottles.bottles.svg`. But if it works for you, then what can I check next?

I took a random package with an SVG icon and it uses the same relative path: `result/share/icons/hicolor/scalable/apps/qgit.svg`. That app/icon works for me in GNOME launcher.

So weird that bottles icon doesn't work for me...
