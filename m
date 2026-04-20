From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: Include TestFsType patch
Date: Mon, 20 Apr 2026 20:17:35 +0000
Message-ID: <511840.c4284001060@nixpkgs.nixlore.dev>
In-Reply-To: <511840@nixpkgs.nixlore.dev>
References: <511840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511840#issuecomment-4284001060
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not understand why this failed on `x86_64-darwin`:

```
prometheus-assets> Test Suites: 1 passed, 1 total
prometheus-assets> Tests:       54 passed, 54 total
prometheus-assets> Snapshots:   0 total
prometheus-assets> Time:        0.782 s
prometheus-assets> Ran all test suites.
error: Cannot build '/nix/store/md38yl71skywjl8n6gvc2kafimlkg5p5-prometheus-assets-3.11.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/x52ch8zkslh897f4ln53wlvgj6fvp1f4-prometheus-assets-3.11.2
```
