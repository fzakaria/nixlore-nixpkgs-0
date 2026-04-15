From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Wed, 15 Apr 2026 11:02:44 +0000
Message-ID: <506150.c4251439773@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#issuecomment-4251439773
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result (Ubuntu 24.04)

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506150`
Commit: `e2669d7ff1120ff94a80d327113f23b667454340`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mpm-unwrapped

  :white_check_mark: 1 package built:

- mpm

---

Error logs: `x86_64-linux`

mpm-unwrapped
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/fh2ph7dxggmj30lp6aprlcvh1c5clij0-mpm-unwrapped-2026.3
shrinking /nix/store/fh2ph7dxggmj30lp6aprlcvh1c5clij0-mpm-unwrapped-2026.3/bin/mpm
checking for references to /build/ in /nix/store/fh2ph7dxggmj30lp6aprlcvh1c5clij0-mpm-unwrapped-2026.3...
patching script interpreter paths in /nix/store/fh2ph7dxggmj30lp6aprlcvh1c5clij0-mpm-unwrapped-2026.3
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Executing versionCheckPhase
Did not find version 2026.3 in the output of the command /nix/store/fh2ph7dxggmj30lp6aprlcvh1c5clij0-mpm-unwrapped-2026.3/bin/mpm --version
env: &#x27;{{storeDir}}/bin/mpm&#x27;: No such file or directory
Did not find version 2026.3 in the output of the command /nix/store/fh2ph7dxggmj30lp6aprlcvh1c5clij0-mpm-unwrapped-2026.3/bin/mpm --help
env: &#x27;{{storeDir}}/bin/mpm&#x27;: No such file or directory</pre>
