From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: add missing runtime geo deps
Date: Sat, 22 Nov 2025 14:49:27 +0000
Message-ID: <464007.c3566772374@nixpkgs.nixlore.dev>
In-Reply-To: <464007@nixpkgs.nixlore.dev>
References: <464007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464007#issuecomment-3566772374
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure whether something is mssing or it's just a problem with GNOME's server (blocking my IP or etc) but with geocode-glib any point on the map is labeled as Switherland and I see this in terminal:
```
(.Telegram-wrapped:170323): GLib-CRITICAL **: 18:30:50.201: g_ascii_strtod: assertion 'nptr != NULL' failed
```
Which might be due to https://nominatim.gnome.org returning something unexpected though (it always returns 403 if I try to open it via browser)...

Would be nice if anyone else checked.
