From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Tue, 21 Jul 2026 16:39:11 +0000
Message-ID: <471079.c5036581707@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#issuecomment-5036581707
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I end up using this package by setting session variable like

```nix
environment.sessionVariables.JUPYTER_PATH = [ "${pkgs.arkWrapped}/share" ];
```

It works like a charm, no need to create kernel spec in home folder. I'm very satisfied with the current state of PR right now. @detroyejr
