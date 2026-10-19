From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: corretto25: jspawnhelper missing executable bit
Date: Mon, 19 Oct 2026 10:10:18 +0000
Message-ID: <510605.c6264791737@nixpkgs.nixlore.dev>
In-Reply-To: <510605@nixpkgs.nixlore.dev>
References: <510605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510605#issuecomment-6264791737
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can confirm as well (using latest nixpkgs-unstable), that the problem is fixed.
```
> la /nix/store/fy2xq04fc6g6wm78hbrkk5hrhnn0f3qb-corretto25-25.0.1.9.1/lib/corretto/lib/jspawnhelper 
.r-xr-xr-x root root 28 KB Wed Dec 31 17:00:01 1969  /nix/store/fy2xq04fc6g6wm78hbrkk5hrhnn0f3qb-corretto25-25.0.1.9.1/lib/corretto/lib/jspawnhelper
```
