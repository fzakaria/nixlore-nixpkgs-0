From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.79 -> 0.107.80
Date: Wed, 11 Nov 2026 04:23:28 +0000
Message-ID: <585101.c6786956422@nixpkgs.nixlore.dev>
In-Reply-To: <585101@nixpkgs.nixlore.dev>
References: <585101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585101#issuecomment-6786956422
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, turning on local networking solves some problems, but not all of them. 
```
adguardhome> --- FAIL: TestDoQServer (0.05s)
adguardhome>     dnsforward_internal_test.go:601:
adguardhome>            Error Trace:    /nix/var/nix/builds/nix-80917-2913770557/source/internal/dnsforward/dnsforward_internal_test.go:601
adguardhome>            Error:          Received unexpected error:
adguardhome>                            getting conn: dialing quic connection to quic://127.0.0.1:60554: write udp [::]:51352->127.0.0.1:60554: sendmsg: operation not permitted
adguardhome>            Test:           TestDoQServer
adguardhome> FAIL
adguardhome> FAIL       github.com/AdguardTeam/AdGuardHome/internal/dnsforward  2.062s
adguardhome> FAIL
```
