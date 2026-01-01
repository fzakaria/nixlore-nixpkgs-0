From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lx-music-desktop: fix build by pinning nodejs to 22
Date: Thu, 01 Jan 2026 10:22:50 +0000
Message-ID: <475847.c3703514574@nixpkgs.nixlore.dev>
In-Reply-To: <475847@nixpkgs.nixlore.dev>
References: <475847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475847#issuecomment-3703514574
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```plaintext
[nix-shell:~/.cache/nixpkgs-review/pr-475847]$ ./results/lx-music-desktop-x86_64-linux/bin/lx-music-desktop
18:19:38.096 › App starting...
Unhandled electron-log error Error: electron-log can't determine the app name. It tried these methods:
1. Use `electron.app.name`
2. Use productName or name from the nearest package.json`
You can also set it through log.transports.file.setAppName()
    at NodeExternalApi.getAppName (/nix/store/ngc0iw8cms0dl8fzq02k5h5lz0l1sv14-lx-music-desktop-2.12.0/opt/lx-music-desktop/resources/app.asar/dist/main.js:775:13)
    at NodeExternalApi.getPathVariables (/nix/store/ngc0iw8cms0dl8fzq02k5h5lz0l1sv14-lx-music-desktop-2.12.0/opt/lx-music-desktop/resources/app.asar/dist/main.js:841:26)
    at initializeOnFirstAccess (/nix/store/ngc0iw8cms0dl8fzq02k5h5lz0l1sv14-lx-music-desktop-2.12.0/opt/lx-music-desktop/resources/app.asar/dist/main.js:16992:23)
    at getFile (/nix/store/ngc0iw8cms0dl8fzq02k5h5lz0l1sv14-lx-music-desktop-2.12.0/opt/lx-music-desktop/resources/app.asar/dist/main.js:17025:5)
    at transport (/nix/store/ngc0iw8cms0dl8fzq02k5h5lz0l1sv14-lx-music-desktop-2.12.0/opt/lx-music-desktop/resources/app.asar/dist/main.js:16968:18)
    at Logger.processMessage (/nix/store/ngc0iw8cms0dl8fzq02k5h5lz0l1sv14-lx-music-desktop-2.12.0/opt/lx-music-desktop/resources/app.asar/dist/main.js:2384:11)
    at Logger.logData (/nix/store/ngc0iw8cms0dl8fzq02k5h5lz0l1sv14-lx-music-desktop-2.12.0/opt/lx-music-desktop/resources/app.asar/dist/main.js:2338:12)
    at <computed> (/nix/store/ngc0iw8cms0dl8fzq02k5h5lz0l1sv14-lx-music-desktop-2.12.0/opt/lx-music-desktop/resources/app.asar/dist/main.js:2288:37)
    at 1055 (/nix/store/ngc0iw8cms0dl8fzq02k5h5lz0l1sv14-lx-music-desktop-2.12.0/opt/lx-music-desktop/resources/app.asar/dist/main.js:11890:16)
    at __webpack_require__ (/nix/store/ngc0iw8cms0dl8fzq02k5h5lz0l1sv14-lx-music-desktop-2.12.0/opt/lx-music-desktop/resources/app.asar/dist/main.js:46269:42)
Trace/breakpoint trap      (core dumped) ./results/lx-music-desktop-x86_64-linux/bin/lx-music-desktop
```
I'll spend some time fixing this issue.
