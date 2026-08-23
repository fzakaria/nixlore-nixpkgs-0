From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python3Packages.django_6: 6.0.8 -> 6.1
Date: Sun, 23 Aug 2026 09:30:34 +0000
Message-ID: <550626.c5385307138@nixpkgs.nixlore.dev>
In-Reply-To: <550626@nixpkgs.nixlore.dev>
References: <550626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550626#issuecomment-5385307138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pretix pins drf and the update seems to break some fixtures https://github.com/pretix/pretix/pull/6470

glitchtip now builds again after the django-async-backend bump 🎉

in pretalx we can probably just relax it https://github.com/pretalx/pretalx/commit/fa838bfdaf40d85fba1d79b321a5b685afe65e93

weblate fails for me to connect to redis

```
weblate> Could not connect to Valkey at /build/run/redis.sock: No such file or directory
```
