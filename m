From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Sat, 10 Jan 2026 03:48:20 +0000
Message-ID: <442904.r3646415421@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#pullrequestreview-3646415421
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hash needs fixing?
```

trying https://github.com/safing/portmaster/archive/refs/tags/v2.1.7.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100  5523k   0  5523k   0     0  5262k     0  --:--:--  0:00:01 --:--:-- 10984k
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/3vwh7db8sap9629gfaw6pmwylh9lw0vk-source.drv':
         specified: sha256-WNiL8csCpTqXWUbGLR4I7i+uVRVbxBBa63EcX99Rjuw=
            got:    sha256-DUDfeSdIH3e5yx1KKW6h6+HKKQ3WNllsdairjAkTdJs=
```
