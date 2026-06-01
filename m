From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 01 Jun 2026 16:42:00 +0000
Message-ID: <487711.c4594609204@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-4594609204
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to break `rocketchat-desktop`'s call to `app.relaunch()`
https://github.com/RocketChat/Rocket.Chat.Electron/blob/3c89e81c7bc41ba742178d3f84070817e6e05f25/src/app/main/app.ts#L85
```
[130229:0601/123947.821485:ERROR:electron/shell/browser/relauncher.cc:148] read: unexpected result 0
```
So the application just fails to launch, as on my computer it always relaunches on start.
