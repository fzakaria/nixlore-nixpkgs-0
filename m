From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskreen: 2.0.4 -> 3.2.16
Date: Wed, 15 Jul 2026 04:54:36 +0000
Message-ID: <542033.c4976992533@nixpkgs.nixlore.dev>
In-Reply-To: <542033@nixpkgs.nixlore.dev>
References: <542033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542033#issuecomment-4976992533
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this build failure caused by remote builder setting?

```
...
structuredAttrs is enabled

trying https://github.com/pavlobu/deskreen/releases/download/v3.2.16/deskreen-ce-3.2.16-arm64.AppImage
  % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
                                 Dload  Upload  Total   Spent   Left   Speed
  0      0   0      0   0      0      0      0                              0
100 148.3M 100 148.3M   0      0 197.6M      0                              0
copying 1 paths...
copying path '/nix/store/zai2nprq8wfwbirx1kyi1lcvg4hqddbj-deskreen-ce-3.2.16-arm64.AppImage' from 'ssh://jrestivo@100.104.74.94'...
/nix/store/zai2nprq8wfwbirx1kyi1lcvg4hqddbj-deskreen-ce-3.2.16-arm64.AppImage
--- Running --check to verify FOD ---
error: Cannot build '/nix/store/b0vm9x7g0bzb88l26mcw0v60rvs8x88l-deskreen-ce-3.2.16-arm64.AppImage.drv'.
       Reason: local builds are disabled (max-jobs = 0)
       Hint: set 'max-jobs' to a non-zero value to enable local builds, or configure remote builders via 'builders'
```
