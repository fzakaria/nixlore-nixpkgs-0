From: "chermnyx" <chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Plasma 6.5
Date: Sat, 20 Sep 2025 16:41:52 +0000
Message-ID: <444055.c3315095799@nixpkgs.nixlore.dev>
In-Reply-To: <444055@nixpkgs.nixlore.dev>
References: <444055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444055#issuecomment-3315095799
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting a custom time for sunrise and sunset for Night Light does not work. I don't know if it's an upstream issue or a packaging issue related to `knighttime` 

I see the following in logs:
```
Sep 20 21:42:08 laptop kwin_wayland[333802]: knighttime: Subscribe() failed: QDBusError("org.freedesktop.DBus.Error.ServiceUnknown", "The name is not activatable")
```
