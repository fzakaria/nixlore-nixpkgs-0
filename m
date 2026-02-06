From: "Systemabel" <Systemabel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasticity 25.3.x: stuttering & lag, unusable
Date: Fri, 06 Feb 2026 19:42:01 +0000
Message-ID: <487729.c3862252321@nixpkgs.nixlore.dev>
In-Reply-To: <487729@nixpkgs.nixlore.dev>
References: <487729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487729#issuecomment-3862252321
X-GitHub-Login: Systemabel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup! That worked! Thanks! Here's the log as well:
```
 ➜ ~ 𝘹 Plasticity                                                                                                                                                                           took 1m16s
13:40:01.623 › MAIN: Process starting...
13:40:01.625 › MAIN: Application version 25.3.8
13:40:01.627 › MAIN: ...Process started

DevTools listening on ws://127.0.0.1:9223/devtools/browser/86af0ce9-9a77-4f7f-84a0-74e3ffe1e90d
13:40:01.696 › MAIN: App ready
loading file:///nix/store/xrfdg770b3y7j6717yp7yddf2xgm8zb2-plasticity-25.3.8/lib/Plasticity/resources/app/.webpack/renderer/app_window/index.html file:///nix/store/xrfdg770b3y7j6717yp7yddf2xgm8zb2-plasticity-25.3.8/lib/Plasticity/resources/app/.webpack/renderer/app_window/index.html
13:40:02.139 › RENDER: Process starting...
13:40:02.415 › RENDER: License validity: true
13:40:02.992 › RENDER: ... Process started
13:40:03.223 › MAIN: Main window loaded
[230938:0206/134003.270874:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
```

Is this ready to close?
