From: "ilovelinux" <ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fastmail-desktop: version 1.4.0 not available for aarch64-darwin
Date: Sat, 05 Sep 2026 18:19:27 +0000
Message-ID: <544729.c5553843993@nixpkgs.nixlore.dev>
In-Reply-To: <544729@nixpkgs.nixlore.dev>
References: <544729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544729#issuecomment-5553843993
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the same happens in x86_64 environment.

```markdown
 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.2, NixOS, 26.11 (Zokor), 26.11.20260904.801bef6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/dgl0m61l12l94psyr98mlyz7r48mkjnx-source`
```


```
error: Cannot build '/nix/store/46qn6sq4im5a22xkdjain7bmqygjyhqm-com.fastmail.Fastmail-1.4.0.AppImage.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7z6jcwcjmch4z48g98k7qirv9nswr41h-com.fastmail.Fastmail-1.4.0.AppImage
       Last 21 log lines:
       > structuredAttrs is enabled
       >
       > trying https://dl.fastmailcdn.com/desktop/production/linux/x64/com.fastmail.Fastmail-1.4.0.AppImage
       >   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
       >                                  Dload  Upload  Total   Spent   Left   Speed
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download com.fastmail.Fastmail-1.4.0.AppImage from any mirror
       For full logs, run:
         nix log /nix/store/46qn6sq4im5a22xkdjain7bmqygjyhqm-com.fastmail.Fastmail-1.4.0.AppImage.drv
error: Cannot build '/nix/store/2h97xdnd1ymjpnzj0a2gzxr1pcv15ynz-fastmail-desktop-1.4.0-extracted.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r9189fn006x5cw23czyhlrhfl9fszrmm-fastmail-desktop-1.4.0-extracted
error: Cannot build '/nix/store/q21rd0mxncr0w5aj9n8zlyzdfpp8pa0d-fastmail-desktop-1.4.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c0p5sz5fk65926m0yfbszd6ywxiimy60-fastmail-desktop-1.4.0
```
