From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Sat, 07 Mar 2026 01:08:26 +0000
Message-ID: <492341.c4015084327@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-4015084327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran over this crash by accident

```
Module /nix/store/vfb0yi46ll8y7zhmgwm5dmwhvifazlf5-libraop-0.0.0-unstable-2026-02-09/bin/cliraop without build-id.
Module libgcc_s.so.1 without build-id.
Module libatomic.so.1 without build-id.
Module libstdc++.so.6 without build-id.
Stack trace of thread 3640882:
#0  0x00007fb875738a24 __pthread_clockjoin_ex (libc.so.6 + 0x9fa24)
#1  0x000055f4b7d450c1 _raopcl_terminate_rtp (/nix/store/vfb0yi46ll8y7zhmgwm5dmwhvifazlf5-libraop-0.0.0-unstable-2026-02-09/bin/cliraop + 0x110c1)
#2  0x000055f4b7d45151 _raopcl_disconnect.part.0 (/nix/store/vfb0yi46ll8y7zhmgwm5dmwhvifazlf5-libraop-0.0.0-unstable-2026-02-09/bin/cliraop + 0x11151)
#3  0x000055f4b7d47558 raopcl_connect (/nix/store/vfb0yi46ll8y7zhmgwm5dmwhvifazlf5-libraop-0.0.0-unstable-2026-02-09/bin/cliraop + 0x13558)
#4  0x000055f4b7d39573 main (/nix/store/vfb0yi46ll8y7zhmgwm5dmwhvifazlf5-libraop-0.0.0-unstable-2026-02-09/bin/cliraop + 0x5573)
#5  0x00007fb8756c4285 __libc_start_call_main (libc.so.6 + 0x2b285)
#6  0x00007fb8756c4338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
#7  0x000055f4b7d3a215 _start (/nix/store/vfb0yi46ll8y7zhmgwm5dmwhvifazlf5-libraop-0.0.0-unstable-2026-02-09/bin/cliraop + 0x6215)
```

Turns out I never persisted the required open ports to my config.
