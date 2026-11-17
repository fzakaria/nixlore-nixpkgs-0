From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-ide: 2.6.0 -> 2.7.0
Date: Tue, 17 Nov 2026 09:22:51 +0000
Message-ID: <587595.c6943971864@nixpkgs.nixlore.dev>
In-Reply-To: <587595@nixpkgs.nixlore.dev>
References: <587595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587595#issuecomment-6943971864
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it crashes because it downloaded own copy of agy 

```
 [HUB STDERR] Could not start dynamically linked executable: /home/kirillvr/.gemini/bin/agy
    [HUB STDERR] NixOS cannot run dynamically linked executables intended for generic
    [HUB STDERR] linux environments out of the box. For more information, see:
    [HUB STDERR] https://nix.dev/permalink/stub-ld
    [LAUNCH ERROR] Server process exited unexpectedly with code 127, signal null
    [LAUNCH ERROR] Server process terminated early during startup probe (attempt 1).
```

@schembriaiden do you use fhs ? or have nix-ld enabled ? or some other reason it doesn't download copy of agy ?
