From: "alexphanna" <alexphanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Sat, 27 Sep 2025 22:27:25 +0000
Message-ID: <437992.c3342084587@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3342084587
X-GitHub-Login: alexphanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a wip but working [package here](https://codeberg.org/nuko/walkure/src/commit/36af1fbf5f08e2c20e1c63f51a692daad82ce154/nix/packages/stremio-linux-shell.nix) in my personal config, if that's of use to anybody.

I tried to use your package, it seemingly builds fine, but when I launch stremio I get the following error:

```
[0927/182611.971487:ERROR:libcef_dll2.cc(68)] Request for unsupported CEF API version 13700
[0927/182611.971560:FATAL:command_line_cpptoc.cc(421)] CefCommandLine_0_CppToC called with invalid version -1
zsh: trace trap (core dumped)  stremio
```

Any ideas? Thanks
