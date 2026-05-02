From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] brlcad: 7.38.2 -> 7.42.2
Date: Sat, 02 May 2026 17:45:11 +0000
Message-ID: <515775.c4364378960@nixpkgs.nixlore.dev>
In-Reply-To: <515775@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775#issuecomment-4364378960
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `nixpkgs-review` refuses to build on darwin because `gdal` is failing now:
- https://hydra.nixos.org/build/324744454
- https://hydra.nixos.org/build/327834862

Since I don't have a mac anyway I'm glad to leave the bomb to anyone fixing `gdal` 😃
