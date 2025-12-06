From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl-jstest: 0.2.2-unstable-2025-03-27 -> 0.2.2-unstable-2025-12-05
Date: Sat, 06 Dec 2025 13:28:35 +0000
Message-ID: <468247.r3547622617@nixpkgs.nixlore.dev>
In-Reply-To: <468247@nixpkgs.nixlore.dev>
References: <468247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468247#pullrequestreview-3547622617
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux. LGTM

You may consider adding update script so these updates are handled automatically:

```nix
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
