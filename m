From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] discord: use distro layout for stable and Darwin
Date: Sat, 02 May 2026 14:14:05 +0000
Message-ID: <515876.c4364000061@nixpkgs.nixlore.dev>
In-Reply-To: <515876@nixpkgs.nixlore.dev>
References: <515876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515876#issuecomment-4364000061
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515876`
Commit: [`dbfa93c5df488f3aa9990940319a6a97a4e1d8a0`](https://github.com/NixOS/nixpkgs/commit/dbfa93c5df488f3aa9990940319a6a97a4e1d8a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbfa93c5df488f3aa9990940319a6a97a4e1d8a0..pull/515876/head))
Merge: [`248ca108a556f74bc2517174bc76c87b59beb72d`](https://github.com/NixOS/nixpkgs/commit/248ca108a556f74bc2517174bc76c87b59beb72d)

Logs: https://github.com/FlameFlag/nixpkgs-review-gha/actions/runs/25253601298

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- discord-canary
- discord-development
- discord-ptb

  :white_check_mark: 1 package built:

- discord

---

Error logs: `x86_64-linux`

discord-canary
<pre>    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/ga6gjvcsz9v6n1yb0pl52ir8l9g0h1yg-discord-canary-1.0.1013/opt/DiscordCanary/modules/discord_utils/node_modules/windows-notification-state/build/Release/obj.target/notificationstate.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/ga6gjvcsz9v6n1yb0pl52ir8l9g0h1yg-discord-canary-1.0.1013/opt/DiscordCanary/modules/discord_spellcheck/node_modules/cld/build/Release/cld.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/ga6gjvcsz9v6n1yb0pl52ir8l9g0h1yg-discord-canary-1.0.1013/opt/DiscordCanary/modules/discord_spellcheck/node_modules/cld/build/Release/obj.target/cld.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libssl.so.1.1 wanted by /nix/store/ga6gjvcsz9v6n1yb0pl52ir8l9g0h1yg-discord-canary-1.0.1013/opt/DiscordCanary/modules/discord_dispatch/discord_dispatch.node
error: auto-patchelf could not satisfy dependency libcrypto.so.1.1 wanted by /nix/store/ga6gjvcsz9v6n1yb0pl52ir8l9g0h1yg-discord-canary-1.0.1013/opt/DiscordCanary/modules/discord_dispatch/discord_dispatch.node
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>

discord-development
<pre>    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/slsj73v1g4sxa32r28jwbih1lw77a8ig-discord-development-1.0.980/opt/DiscordDevelopment/modules/discord_utils/node_modules/windows-notification-state/build/Release/obj.target/notificationstate.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/slsj73v1g4sxa32r28jwbih1lw77a8ig-discord-development-1.0.980/opt/DiscordDevelopment/modules/discord_spellcheck/node_modules/cld/build/Release/cld.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/slsj73v1g4sxa32r28jwbih1lw77a8ig-discord-development-1.0.980/opt/DiscordDevelopment/modules/discord_spellcheck/node_modules/cld/build/Release/obj.target/cld.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libssl.so.1.1 wanted by /nix/store/slsj73v1g4sxa32r28jwbih1lw77a8ig-discord-development-1.0.980/opt/DiscordDevelopment/modules/discord_dispatch/discord_dispatch.node
error: auto-patchelf could not satisfy dependency libcrypto.so.1.1 wanted by /nix/store/slsj73v1g4sxa32r28jwbih1lw77a8ig-discord-development-1.0.980/opt/DiscordDevelopment/modules/discord_dispatch/discord_dispatch.node
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>

discord-ptb
<pre>    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/krr7j7gass2m9fh0vn1j938nm1hs1nsz-discord-ptb-1.0.189/opt/DiscordPTB/modules/discord_utils/node_modules/windows-notification-state/build/Release/obj.target/notificationstate.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/krr7j7gass2m9fh0vn1j938nm1hs1nsz-discord-ptb-1.0.189/opt/DiscordPTB/modules/discord_spellcheck/node_modules/cld/build/Release/cld.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
searching for dependencies of /nix/store/krr7j7gass2m9fh0vn1j938nm1hs1nsz-discord-ptb-1.0.189/opt/DiscordPTB/modules/discord_spellcheck/node_modules/cld/build/Release/obj.target/cld.node
    libstdc++.so.6 -&gt; found: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib
    libgcc_s.so.1 -&gt; found: /nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
setting RPATH to: /nix/store/si4q3zks5mn5jhzzyri9hhd3cv789vlm-gcc-15.2.0-lib/lib:/nix/store/wrxyd3k2f4bmh52pr5rpdjxxsm5r2qxm-gcc-15.2.0-libgcc/lib
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libssl.so.1.1 wanted by /nix/store/krr7j7gass2m9fh0vn1j938nm1hs1nsz-discord-ptb-1.0.189/opt/DiscordPTB/modules/discord_dispatch/discord_dispatch.node
error: auto-patchelf could not satisfy dependency libcrypto.so.1.1 wanted by /nix/store/krr7j7gass2m9fh0vn1j938nm1hs1nsz-discord-ptb-1.0.189/opt/DiscordPTB/modules/discord_dispatch/discord_dispatch.node
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- discord
- discord-canary
- discord-development
- discord-ptb

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- discord
- discord-canary
- discord-development
- discord-ptb

Hmmm, really weird I was able to do it locally? Oh well...
