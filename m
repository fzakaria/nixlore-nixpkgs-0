From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imgui: 1.91.4 -> 1.93.0, imtui: patch, dartsim: 6.15.0 -> 6.20.3
Date: Mon, 02 Nov 2026 11:58:16 +0000
Message-ID: <582140.c6576560896@nixpkgs.nixlore.dev>
In-Reply-To: <582140@nixpkgs.nixlore.dev>
References: <582140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582140#issuecomment-6576560896
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fail on darwin, I'll fix this:
```
  dartsim> /nix/build/nix-4398-482031302/source/examples/demos/DisplaySettingsCocoa.mm:15:10: fatal error: 'osgViewer/api/Cocoa/GraphicsWindowCocoa' file not found
  dartsim>    15 | #include <osgViewer/api/Cocoa/GraphicsWindowCocoa>
  dartsim>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  dartsim> 1 error generated.
  dartsim> make[3]: *** [examples/demos/CMakeFiles/UNIT_examples_demos_DisplaySettings.dir/build.make:135: examples/demos/CMakeFiles/UNIT_examples_demos_DisplaySettings.dir/DisplaySettingsCocoa.mm.o] Error 1
```
