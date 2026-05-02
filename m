From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Sat, 02 May 2026 00:37:36 +0000
Message-ID: <487341.c4362379513@nixpkgs.nixlore.dev>
In-Reply-To: <487341@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#issuecomment-4362379513
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/cdsrll68ap5bjsi7yx966qm5vylqmqdh-nghttp2-1.69.0.drv' failed with exit code 1;
       last 25 log lines:
       > Hunk #6 succeeded at 10646 (offset 682 lines).
       > Hunk #7 succeeded at 10668 (offset 682 lines).
       > Hunk #8 FAILED at 9999.
       > Hunk #9 succeeded at 10733 (offset 683 lines).
       > Hunk #10 succeeded at 10843 (offset 683 lines).
       > Hunk #11 FAILED at 10466.
       > Hunk #12 FAILED at 10492.
       > Hunk #13 FAILED at 10518.
       > Hunk #14 FAILED at 10549.
       > Hunk #15 FAILED at 10580.
       > Hunk #16 FAILED at 10611.
       > Hunk #17 FAILED at 10662.
       > Hunk #18 FAILED at 10690.
       > Hunk #19 succeeded at 11404 (offset 683 lines).
       > Hunk #20 FAILED at 10741.
       > Hunk #21 succeeded at 11449 (offset 683 lines).
       > Hunk #22 succeeded at 11516 (offset 683 lines).
       > Hunk #23 succeeded at 11529 (offset 683 lines).
       > Hunk #24 FAILED at 10857.
       > Hunk #25 succeeded at 11563 (offset 683 lines).
       > Hunk #26 FAILED at 10891.
       > Hunk #27 succeeded at 11641 (offset 683 lines).
       > Hunk #28 FAILED at 11243.
       > Hunk #29 succeeded at 12001 (offset 683 lines).
       > 15 out of 29 hunks FAILED -- saving rejects to file tests/nghttp2_session_test.c.rej
```

Staging seems to be pretty badly busted here so I can't actually build it... do you have a version rebased on master somewhere I can test?
