From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bmake-20251111
Date: Wed, 11 Feb 2026 15:44:21 +0000
Message-ID: <489431.c3885282663@nixpkgs.nixlore.dev>
In-Reply-To: <489431@nixpkgs.nixlore.dev>
References: <489431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489431#issuecomment-3885282663
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this trying to build nix itself as flake input

```
error: Cannot build '/nix/store/68vdqg493p8kziav922d3409ryzdmnsm-bmake-20250804.tar.gz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/l88da6pszjbr5pnybzcdjihx4j6q10v6-bmake-20250804.tar.gz
       Last 16 log lines:
       >
       > trying https://www.crufty.net/ftp/pub/sjg/bmake-20250804.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (7) Failed to connect to www.crufty.net port 443 after 887 ms: Could not connect to server
       > Warning: Problem (retrying all errors). Will retry in 1 seconds. 3 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (7) Failed to connect to www.crufty.net port 443 after 210 ms: Could not connect to server
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (7) Failed to connect to www.crufty.net port 443 after 217 ms: Could not connect to server
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retries
       > Warning: left.
       For full logs, run:
         nix log /nix/store/68vdqg493p8kziav922d3409ryzdmnsm-bmake-20250804.tar.gz.drv
```
