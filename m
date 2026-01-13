From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librttopo: change src to gitlab mirror
Date: Tue, 13 Jan 2026 12:13:25 +0000
Message-ID: <478160.c3743991304@nixpkgs.nixlore.dev>
In-Reply-To: <478160@nixpkgs.nixlore.dev>
References: <478160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478160#issuecomment-3743991304
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build --expr 'let pkgs = import ./. { }; in pkgs.librttopo.src'
/nix/store/99c17c10wpsahrj3jwd1c4r946scnfgx-source
```
```
$ nix-build --expr 'let pkgs = import ./. { }; in pkgs.librttopo.src' --check
checking outputs of '/nix/store/bg093xrw8m4rdzi1pwigw7rql4n7icbz-source.drv'...
structuredAttrs is enabled

trying https://git.osgeo.org/gitea/rttopo/librttopo/archive/librttopo-1.1.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   154 100   154   0     0   260     0  --:--:-- --:--:-- --:--:--   260
  0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
100   154 100   154   0     0   879     0  --:--:-- --:--:-- --:--:--   880
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.
100   154 100   154   0     0   878     0  --:--:-- --:--:-- --:--:--   880
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
100   154 100   154   0     0   862     0  --:--:-- --:--:-- --:--:--   865
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
error: cannot download source from any mirror
error: Cannot build '/nix/store/bg093xrw8m4rdzi1pwigw7rql4n7icbz-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/99c17c10wpsahrj3jwd1c4r946scnfgx-source
       Last 22 log lines:
       > structuredAttrs is enabled
       >
       > trying https://git.osgeo.org/gitea/rttopo/librttopo/archive/librttopo-1.1.0.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   154 100   154   0     0   260     0  --:--:-- --:--:-- --:--:--   260
       >   0     0   0     0   0     0     0     0  --:--:--  0:00:01 --:--:--     0
       > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       > 100   154 100   154   0     0   879     0  --:--:-- --:--:-- --:--:--   880
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       > 100   154 100   154   0     0   878     0  --:--:-- --:--:-- --:--:--   880
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       > 100   154 100   154   0     0   862     0  --:--:-- --:--:-- --:--:--   865
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > error: cannot download source from any mirror
       For full logs, run:
         nix log /nix/store/bg093xrw8m4rdzi1pwigw7rql4n7icbz-source.drv
```
