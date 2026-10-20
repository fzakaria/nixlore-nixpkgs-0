From: "ern775" <ern775@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iloader: 2.3.8 -> 2.3.10
Date: Tue, 20 Oct 2026 06:19:14 +0000
Message-ID: <576130.c6284752391@nixpkgs.nixlore.dev>
In-Reply-To: <576130@nixpkgs.nixlore.dev>
References: <576130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576130#issuecomment-6284752391
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply adding:
```
passthru.updateScript = nix-update-script {
    extraArgs = [
      "--subpackage"
      "nodeModules"
    ];
  };
```
seems to have done the trick.

After this gets merged I'll open a seperate mr for it.
