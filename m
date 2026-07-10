From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ONLYOFFICE DesktopEditors: updates
Date: Fri, 10 Jul 2026 10:49:00 +0000
Message-ID: <526315.c4934542559@nixpkgs.nixlore.dev>
In-Reply-To: <526315@nixpkgs.nixlore.dev>
References: <526315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526315#issuecomment-4934542559
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with https://github.com/brsvh/chinese-fonts-overlay and `inputs.chinese-fonts-overlay.packages."${system}".windows-fonts` 

I am not sure if it is a problem of this flake or this pr

```
onlyoffice-fonts-dir> cp: cannot create regular file '/nix/store/lc7gzjkx2b68ym6hyval6p018i651x2n-onlyoffice-fonts-dir/corbelb.ttf': Permission denied
error: Cannot build '/nix/store/1v8id12pfniwvk8dkjylybbpq7g77nn0-onlyoffice-fonts-dir.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/lc7gzjkx2b68ym6hyval6p018i651x2n-onlyoffice-fonts-dir
       Last 1 log lines:
       > cp: cannot create regular file '/nix/store/lc7gzjkx2b68ym6hyval6p018i651x2n-onlyoffice-fonts-dir/corbelb.ttf': Permission denied
       For full logs, run:
         nix log /nix/store/1v8id12pfniwvk8dkjylybbpq7g77nn0-onlyoffice-fonts-dir.drv
```
