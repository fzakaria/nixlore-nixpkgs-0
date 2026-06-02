From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Tue, 02 Jun 2026 15:29:47 +0000
Message-ID: <487711.c4603986387@nixpkgs.nixlore.dev>
In-Reply-To: <487711@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#issuecomment-4603986387
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw just wanted to say that the current naming of the hook is kinda backwards as compared to the already existing hooks:
|hook name|shell functions|
|----|------|
|`qt6.wrapQtAppsHook`|`wrapQtApp`/`makeQtWrapper`|
|`wrapGAppsHook3`|`wrapGApp`|
|`python3Packages.wrapPython`|`wrapPythonPrograms`|
|N/A|`wrapDotnetProgram`|
|`octave.wrapOctave`|`wrapOctavePrograms` (barely used)|
|`wrapWithXFileSearchPathHook`|`wrapWithXFileSearchPath`|

following this pattern it should be something like `wrapElectronAppHook` with the shell function being something like `wrapElectronApp`.

The only example I found with reverse naming scheme was `libcosmicAppHook` with `libcosmicAppWrapHook`.

I know it's not really the time for nitpicking the naming, but I wanted to share anyway to get your opinion.
