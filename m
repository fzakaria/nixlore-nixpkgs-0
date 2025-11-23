From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.georss-client: 0.18 -> 0.19
Date: Sun, 23 Nov 2025 10:00:01 +0000
Message-ID: <463829.c3567740687@nixpkgs.nixlore.dev>
In-Reply-To: <463829@nixpkgs.nixlore.dev>
References: <463829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463829#issuecomment-3567740687
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, `nixpkgs-review` complains on x86_64.

```bash
[...]
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for georss_client-0.19-py3-none-any.whl
       >   - xmltodict>=1.0.2 not satisfied by version 0.15.1
       For full logs, run:
         nix-store -l /nix/store/2hb7inld48sx11hdjs57knfna9ibih5q-python3.13-georss-client-0.19-unstable-20251121.drv
error: Cannot build '/nix/store/vi04y0zkdqllpkpjgqfsvfy6b51n9x7k-python3.13-georss-generic-client-0.8.drv'.
       Reason: 1 dependency failed.
```
