From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdb: 1.4.14 -> 1.4.15
Date: Tue, 27 Jan 2026 12:29:49 +0000
Message-ID: <482159.c3804960093@nixpkgs.nixlore.dev>
In-Reply-To: <482159@nixpkgs.nixlore.dev>
References: <482159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482159#issuecomment-3804960093
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Cannot build '/nix/store/38ps1ykyfwaygi1jc8kgjm24sv7n8606-tdb-1.4.15.tar.gz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7nk43d8h64f6g8c5rfk60ay2ajx7a77z-tdb-1.4.15.tar.gz
       Last 25 log lines:
       > Warning: left.
       >   1 715138   1 14097   0     0    14     0  14:11:21  0:16:29 13:54:52     0
       > curl: (56) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   2 701041   2 14059   0     0    14     0  13:54:34  0:16:27 13:38:07     0
       > curl: (56) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       >
       > trying http://download.samba.org/pub/tdb/tdb-1.4.15.tar.gz
       > ** Resuming transfer from byte position 66503
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       >   2 686982   2 14097   0     0    14     0  13:37:50  0:16:27 13:21:23     0
       > curl: (56) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   2 672885   2 14097   0     0    14     0  13:21:03  0:16:26 13:04:37     0
       > curl: (56) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   2 658788   2 14097   0     0    14     0  13:04:16  0:16:29 12:47:47     0
       > curl: (56) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   2 644691   2 14058   0     0    14     0  12:47:29  0:16:27 12:31:02     0
       > curl: (56) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > error: cannot download tdb-1.4.15.tar.gz from any mirror
       For full logs, run:
         nix log /nix/store/38ps1ykyfwaygi1jc8kgjm24sv7n8606-tdb-1.4.15.tar.gz.drv
```
