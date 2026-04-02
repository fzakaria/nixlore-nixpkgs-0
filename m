From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri-qt6.suru-icon-theme: 2025.05.0 -> 2026.03.0
Date: Thu, 02 Apr 2026 21:24:00 +0000
Message-ID: <505875.c4180558811@nixpkgs.nixlore.dev>
In-Reply-To: <505875@nixpkgs.nixlore.dev>
References: <505875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505875#issuecomment-4180558811
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * index.theme: Inherit from Adwaita instead of Humanity,gnome

Config is now:

```
Inherits=Adwaita,hicolor
```

So should prolly adjust the `propagatedBuildInputs` to `adwaita-icon-theme`, and check if everything looks fine with that. The workaround for Lomiri startup could also use another check, to see if it's still necessary…
