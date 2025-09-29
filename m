From: "squarepear" <squarepear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdscript-formatter: init at 0.14.0
Date: Mon, 29 Sep 2025 15:45:30 +0000
Message-ID: <445935.c3347748137@nixpkgs.nixlore.dev>
In-Reply-To: <445935@nixpkgs.nixlore.dev>
References: <445935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445935#issuecomment-3347748137
X-GitHub-Login: squarepear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome, seems to work! I did notice that the version still shows as `0.10.1` from the cli. It doesn't change any functionality though, so it is not necessarily a blocker.

```bash
> ./result/bin/gdscript-formatter -V
gdscript-formatter 0.10.1
```

Still not 100% sure about using `deepClone`, but since it works, I think it might be worth just getting this merged and coming back with a new PR and solution later. I'll unmark this PR as a draft, then it just needs reviews and it can be merged!
