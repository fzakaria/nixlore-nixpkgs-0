From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.1.2035 -> 9.1.2109
Date: Tue, 27 Jan 2026 00:34:33 +0000
Message-ID: <484220.c3802464843@nixpkgs.nixlore.dev>
In-Reply-To: <484220@nixpkgs.nixlore.dev>
References: <484220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484220#issuecomment-3802464843
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary of changes from [v9.1.2035 to v9.1.2109](https://github.com/vim/vim/compare/v9.1.2035...v9.1.2109)

This update includes **74 patches** and numerous runtime updates.

### Bug Fixes
- **Ruby 4.0 support**: Build errors and crashes fixed ([2036](https://github.com/vim/vim/commit/eea85983cbe266f2b1be2a7e2860cb0dbe58c291), [2039](https://github.com/vim/vim/commit/871d2cc2ef4e32b091368a9b1e197b00ff664f08), [2091](https://github.com/vim/vim/commit/3b67993a64ba1e74da9e2b456228d875d4624b6f))
- **Clipboard**: Copying broken with `'go-P'` ([2057](https://github.com/vim/vim/commit/4157787be8a3f8410c114e37c190e8e73ad16a2e)), Wayland issues with external programs ([2089](https://github.com/vim/vim/commit/8b8f10d3d818bae31b17e456ed578d2188140196))
- **Crashes**: `:tabonly` in BufUnload ([2087](https://github.com/vim/vim/commit/fa64f92f6ab8b8080bdba77155e7bb3530fa21f6)), `'wildmenu'` with Ctrl-Y after Ctrl-A ([2098](https://github.com/vim/vim/commit/311b98d94256038fd2a5a823edcb6ab50d2fc8e8)), heap-use-after-free in TabClosedPre ([2093](https://github.com/vim/vim/commit/8fc7042b3da3939213bb3f4216dc581703a954dd))
- **Completion**: Segfault during filename completion ([2064](https://github.com/vim/vim/commit/4895ae8c0cd144c98cfb05e0162c2caac8f63c4c)), autocomplete breaks with large dict ([2070](https://github.com/vim/vim/commit/a9711b5395ae07cac07ca3a26c0a493f27084f15))
- **Buffer handling**: Division by zero in `:file` ([2055](https://github.com/vim/vim/commit/1aa5ca4ecbef76a4df3a228e115eae7cc939cc86)), `:bd`/`:bw` switching to closing buffer ([2068](https://github.com/vim/vim/commit/63d53de72d94b53172070acb2b1c50489d1133bd)), use-after-free with `'qftf'` ([2079](https://github.com/vim/vim/commit/300ea1133fba310ae8acd7fadc3ab3cc24e8402f))
- **Vim9**: Type issues ([2077](https://github.com/vim/vim/commit/949e3be916e37dfaf87309fcf33fdd326b26f32c), [2096](https://github.com/vim/vim/commit/4a08c8b5d4729b4d5eafe11886611d2053672384), [2101](https://github.com/vim/vim/commit/a7d195415b31ca6168501cac3506e65beb484ada), [2106](https://github.com/vim/vim/commit/7d22f84f0b8107fb2eb7edb5665f08daa5dae12a)), tuple unpacking from imported function ([2054](https://github.com/vim/vim/commit/eb577f9206f621ea77dae175e2af1b0f0a65852f))
- **Windows**: Backspace behavior with ConPTY ([2048](https://github.com/vim/vim/commit/997952a512e077e719011862ce67807e771b129e)), wrong `find` command ([2053](https://github.com/vim/vim/commit/2a3b608355f8b4b9a6432dbe52e584368ed43749))
- **Foldtext**: Not reversed and cut off in `'rightleft'` mode ([2102](https://github.com/vim/vim/commit/b51ac5e378892f085ef6b86f607be4faa2100788))
- **`:normal`**: May change cmdline history ([2107](https://github.com/vim/vim/commit/85241020e808a74221a4befa367ceeda76af7ee0))

### New Filetype Detection
systemd quadlet ([2042](https://github.com/vim/vim/commit/0f93c988e97325bfc54654bc2cf4178fb11ba865)), kos ([2043](https://github.com/vim/vim/commit/96a1caac6b39b523a32d0554cb95e92dbb81e17f)), Nickel ([2059](https://github.com/vim/vim/commit/88f3ac34ea465dc6e74835e0c367220815f76a32)), Rasi include ([2060](https://github.com/vim/vim/commit/b084b8f1db40cba2971db3bdb4528770556e7ddc)), Koka ([2061](https://github.com/vim/vim/commit/969a4a0ba5dc53a8745e9ece10df13f98572603b)), djot ([2062](https://github.com/vim/vim/commit/8d0fcff002d1198f0a6cfe211f6bdcd91466e70f)), tiger ([2094](https://github.com/vim/vim/commit/eb53ed5de01cfc4effc1825ad710999172c138ab)), tiltfiles ([2100](https://github.com/vim/vim/commit/ff0e5d994ca4b533f3c9c43a7a154276b0fa08fb)), NetLinx ([2109](https://github.com/vim/vim/commit/6963e3b8bf46893f8d09e7ea556c37581248e777))

### New Features
- Detect kitty foreground/background color ([2092](https://github.com/vim/vim/commit/682f630a41ac9b397b3cb8643b13a1a1cc47812d))
- `readdirex()` performance improvement ([2104](https://github.com/vim/vim/commit/e89d97aaea0e2e94e07e24271976d0a8d2e23c38))

### Runtime Updates
- **Syntax**: Logtalk, Cangjie, wget, zsh, XML, sqloracle, Racket, sh, cpp, lynx, YAML, krl (Kuka Robot), Rapid (ABB), csh/tcsh, debcontrol, asm
- **Indent**: YAML, sh
- **Ftplugins**: sieve, rst, kitty (new), netrw (no swapfiles), csh, sml, Haskell
- **matchit**: Updated to Release 1.21
- **Translations**: Italian, Russian, German, Serbian, Ukrainian, Japanese, Chinese (tutor ch.1)

### Build/CI
- Mac OS X 10.6 build fix ([2045](https://github.com/vim/vim/commit/bc12a938d9fea5a98b55eaa158b4a4a76a491201))
- GvimExt static linking with MinGW ([2065](https://github.com/vim/vim/commit/7d632a0a7728ef346e7f17355b15023719135eb7))
- Motif GUI compile error fix ([2074](https://github.com/vim/vim/commit/b694561b4d29293d1cfb974ddc72e1599156c626))
