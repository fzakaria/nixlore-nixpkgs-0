From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.5.3 -> 2.6.2
Date: Sat, 19 Jul 2025 12:12:18 +0000
Message-ID: <426186.c3092318928@nixpkgs.nixlore.dev>
In-Reply-To: <426186@nixpkgs.nixlore.dev>
References: <426186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426186#issuecomment-3092318928
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed, build fails if you have this override:

```nix
netdata.override {
   withCups = true;
   withSystemdJournal = false;
};
```
