From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt-panel-profiles: 1.2 -> 1.3
Date: Mon, 18 Aug 2025 20:49:58 +0000
Message-ID: <434288.c3198379433@nixpkgs.nixlore.dev>
In-Reply-To: <434288@nixpkgs.nixlore.dev>
References: <434288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434288#issuecomment-3198379433
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build unfortunately.
```
[johnrtitor@build01:~]$ nix build --print-out-paths github:nixos/nixpkgs/refs/pull/434288/merge#lxqt-panel-profiles
error: builder for '/nix/store/2bc5mvya7pgvc5rybr7asdg6s08dqh8a-source.drv' failed with exit code 1;
       last 17 log lines:
       >
       > trying https://codeberg.org/MrReplikant/lxqt-panel-profiles/archive/1.3.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run:
         nix log /nix/store/2bc5mvya7pgvc5rybr7asdg6s08dqh8a-source.drv
error: 1 dependencies of derivation '/nix/store/z95d3249g1nrqmqxrizzk5fbrs2px2in-lxqt-panel-profiles-1.3.drv' failed to build
```
