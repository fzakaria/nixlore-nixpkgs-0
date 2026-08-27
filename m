From: "Username404-59" <Username404-59@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprproxlock: 0.1.1 -> 0.1.2
Date: Thu, 27 Aug 2026 23:26:56 +0000
Message-ID: <557192.c5446422342@nixpkgs.nixlore.dev>
In-Reply-To: <557192@nixpkgs.nixlore.dev>
References: <557192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557192#issuecomment-5446422342
X-GitHub-Login: Username404-59
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In theory @r-ryantm should update this package

I made this because it wouldn't build without
```
preBuild = ''
  rm -rf tests
'';
```
