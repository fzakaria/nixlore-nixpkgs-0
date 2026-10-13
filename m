From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-desktopeditors: add libGL to FHS env
Date: Tue, 13 Oct 2026 16:11:09 +0000
Message-ID: <573631.c6149904853@nixpkgs.nixlore.dev>
In-Reply-To: <573631@nixpkgs.nixlore.dev>
References: <573631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573631#issuecomment-6149904853
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * You see ANGLE Display::initialize error 12289, and the app falls back to software rendering

@contrafiat Where is that error shown?

Without your PR, with Nix on Ubuntu, I get no GUI error; in the terminal from which I launched I see:
```
No XVisualInfo for format QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SwapBehavior(SingleBuffer), swapInterval 1, profile  QSurfaceFormat::OpenGLContextProfile(NoProfile))
Falling back to using screens root_visual.
```
On NixOS, without your PR, I don't see any errors in the terminal.

Also just to check, is that on `onlyoffice-desktopeditors-9.4.0` which I merged yesterday, or an older version?

* #573403
