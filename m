From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 01 Aug 2026 18:58:05 +0000
Message-ID: <548162.rc3696378363@nixpkgs.nixlore.dev>
In-Reply-To: <548162.r4835474490@nixpkgs.nixlore.dev>
References: <548162@nixpkgs.nixlore.dev> <548162.r4835474490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548162#discussion_r3696378363
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simple64-netplay-server/package.nix b/pkgs/by-name/si/simple64-netplay-server/package.nix

`simple64-netplay-server` returned 404
```
this path will be fetched (24.6 KiB download, 100.1 KiB unpacked):
  /nix/store/dw75qfb319i0d7wj3dx4aybzi2j877vg-source
copying path '/nix/store/dw75qfb319i0d7wj3dx4aybzi2j877vg-source' from 'https://cache.nixos.org'
source> checking outputs of '/nix/store/b5yww34rn56aw5kvk2v68wqr6vjfvcy3-source.drv'
source> structuredAttrs is enabled
source> 
source> trying https://github.com/gopher64/gopher64-netplay-server/archive/refs/tags/v2025.03.1.tar.gz
source>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
source>                                  Dload  Upload  Total   Spent   Left   Speed
source>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
source>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
source>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
source>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 404
source> error: cannot download source from any mirror
error: Cannot build '/nix/store/b5yww34rn56aw5kvk2v68wqr6vjfvcy3-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/dw75qfb319i0d7wj3dx4aybzi2j877vg-source
       Last 21 log lines:
       > structuredAttrs is enabled
       >
       > trying https://github.com/gopher64/gopher64-netplay-server/archive/refs/tags/v2025.03.1.tar.gz
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run:
         nix log /nix/store/b5yww34rn56aw5kvk2v68wqr6vjfvcy3-source.drv
```
