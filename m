From: "thegu5" <thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: server failed to start
Date: Mon, 05 Jan 2026 20:37:23 +0000
Message-ID: <477256.c3712004655@nixpkgs.nixlore.dev>
In-Reply-To: <477256@nixpkgs.nixlore.dev>
References: <477256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477256#issuecomment-3712004655
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



I can't reproduce after following the steps. I tried restarting with and without `services.wivrn.autoStart`, which didn't change anything. Server logs:
```
[2026-01-05T15:20:46.446] WiVRn 25.12 starting
[2026-01-05T15:20:46.446] For Steam games, set command to PRESSURE_VESSEL_IMPORT_OPENXR_1_RUNTIMES=1 %command%
[2026-01-05T15:20:46.459] To pair a new headset use PIN code: xxxxxx
[2026-01-05T15:20:52.424] Service published: enth
```

system info:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20251230.cad22e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/lv4kcr2y4b9k4ynhkga157507zxf372b-source` (I'm not on the very latest unstable due to an unrelated build failure, so maybe the issue was introduced in the last few days?)
