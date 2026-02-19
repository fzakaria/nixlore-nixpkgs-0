From: "ornicar" <ornicar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.13.0 -> 2.13.1
Date: Thu, 19 Feb 2026 20:15:25 +0000
Message-ID: <492227.c3929711898@nixpkgs.nixlore.dev>
In-Reply-To: <492227@nixpkgs.nixlore.dev>
References: <492227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492227#issuecomment-3929711898
X-GitHub-Login: ornicar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

takes a while to compile as usual, then works as expected :heavy_check_mark: 

```
› /nix/store/q6v9papwl2k3fx0ncjgs9w7sn9rw9fbs-fishnet-2.13.1/bin/fishnet --conf ~/fishnet/fishnet.ini                         │
#   _________         .    .                                                                                                  │
#  (..       \_    ,  |\  /|                                                                                                  │
#   \       O  \  /|  \ \/ /                                                                                                  │
#    \______    \/ |   \  /      _____ _     _     _   _      _                                                               │
#       vvvv\    \ |   /  |     |  ___(_)___| |__ | \ | | ___| |_                                                             │
#       \^^^^  ==   \_/   |     | |_  | / __| '_ \|  \| |/ _ \ __|                                                            │
#        `\_   ===    \.  |     |  _| | \__ \ | | | |\  |  __/ |_                                                             │
#        / /\_   \ /      |     |_|   |_|___/_| |_|_| \_|\___|\__| 2.13.1                                                     │
#        |/   \_  \|      /                                                                                                   │
#               \________/      Distributed Stockfish analysis for lichess.org                                                │
                                                                                                                              │
### Checking configuration ...                                                                                                │
                                                                                                                              │
Endpoint: https://lichess.org/fishnet                                                                                         │
Backlog: Join queue if user backlog >= 0ns or system backlog >= 0ns                                                           │
CPU features: SSE2 | POPCNT | SSE41 | AVX2 | FAST_BMI2 | AVX512 | VNNI512 | AVX512ICL                                         │
Engines: stockfish-x86-64-avx512icl, fairy-stockfish-x86-64-vnni512 (for GPLv3, run: /nix/store/q6v9papwl2k3fx0ncjgs9w7sn9rw9f│
bs-fishnet-2.13.1/bin/fishnet license)                                                                                        │
Cores: 16                                                                                                                     │
                                                                                                                              │
### Running (CTRL-C to stop) ...                                                                                              │
                                                                                                                              │
Resuming from "/home/thib/.fishnet-stats" ...                                                                                 │
[     |           ] 16 cores, 0 queued, latest: https://lichess.org/1e8FZYez#18                                               │
[     |           ] https://lichess.org/1e8FZYez finished (1993 knps/core)                                                    │
[=====|===========> 16 cores, 74 queued, latest: https://lichess.org/4PTjK9ha#15                                              │
[=====|===========> https://lichess.org/4PTjK9ha finished (1646 knps/core)                                                    │
[=====|=====      ] 16 cores, 31 queued, latest: https://lichess.org/Vdzo8md2#18 
```
