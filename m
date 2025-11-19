From: "malmeloo" <malmeloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: winboat
Date: Wed, 19 Nov 2025 12:49:42 +0000
Message-ID: <462513.c3552529763@nixpkgs.nixlore.dev>
In-Reply-To: <462513@nixpkgs.nixlore.dev>
References: <462513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462513#issuecomment-3552529763
X-GitHub-Login: malmeloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this appears to be caused by the recent nodejs update somehow. 25.05 still has the older version, so until then something like this at least allows winboat to build:

```
(unstable.winboat.override {nodejs_24 = pkgs.nodejs_24;})
```
