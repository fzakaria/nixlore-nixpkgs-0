From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: 2.5.8 -> 2.6.0
Date: Fri, 09 Jan 2026 18:47:01 +0000
Message-ID: <478062.r3645164981@nixpkgs.nixlore.dev>
In-Reply-To: <478062@nixpkgs.nixlore.dev>
References: <478062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478062#pullrequestreview-3645164981
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM still functions but see a bug that should probably be fixed upstream 

```bash
Traceback (most recent call last):
  File "/nix/store/nrsqvn85w7n5f6hjzgsp09k6ixmwjai6-udiskie-2.6.0/lib/python3.13/site-packages/udiskie/appindicator.py", line 60, in _on_show
    self._update_menu()
    ^^^^^^^^^^^^^^^^^
AttributeError: 'AppIndicatorIcon' object has no attribute '_update_menu'. Did you mean: 'update_menu'?
```

Reviewed-by: khaneliman <khaneliman@users.noreply.github.com>
