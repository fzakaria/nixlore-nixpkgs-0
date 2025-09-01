From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunsetr: 0.7.1 -> 0.8.0
Date: Mon, 01 Sep 2025 21:20:00 +0000
Message-ID: <439320.c3243269207@nixpkgs.nixlore.dev>
In-Reply-To: <439320@nixpkgs.nixlore.dev>
References: <439320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439320#issuecomment-3243269207
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding [https://github.com/NixOS/nixpkgs/issues/439298#issuecomment-3243211284](this),

found a handful of packages doing a similar thing and only one instance of a _module_ which adds the config to `/etc`:

```
      # Create suspend config
      environment.etc."systemd/system-sleep/fw-fanctrl-suspend.sh".source =
        "${cfg.package}/share/fw-fanctrl/fw-fanctrl-suspend";
```

Not sure what's the takeaway tho.
