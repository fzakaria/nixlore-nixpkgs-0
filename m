From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] virtualbox: 7.1.12 -> 7.2.0
Date: Wed, 03 Sep 2025 18:43:52 +0000
Message-ID: <435491.c3250359428@nixpkgs.nixlore.dev>
In-Reply-To: <435491@nixpkgs.nixlore.dev>
References: <435491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435491#issuecomment-3250359428
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error, probably the package nix file needs some tweaking to use the linked release

```
error: builder for '/nix/store/prgk68vl1zvdkw4i9i40cgvybbrwa8ma-virtualbox-7.2.0-kvm-dev-20250207.patch.drv' failed with exit code 1;
       last 17 log lines:
       >
       > trying https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-20250207/kvm-backend-7.2.0-dev-20250207.patch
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
       > error: cannot download virtualbox-7.2.0-kvm-dev-20250207.patch from any mirror
       For full logs, run:
         nix log /nix/store/prgk68vl1zvdkw4i9i40cgvybbrwa8ma-virtualbox-7.2.0-kvm-dev-20250207.patch.drv
```

(Date would need to be changed)
