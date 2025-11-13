From: "paulperegud" <paulperegud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Thu, 13 Nov 2025 12:25:12 +0000
Message-ID: <460892.c3527575126@nixpkgs.nixlore.dev>
In-Reply-To: <460892@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#issuecomment-3527575126
X-GitHub-Login: paulperegud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460892 --checkout commit --package yt-dlp --package yt-dlp-light`
Commit: `7910f1aa064d98d2b0975a36908c865f17d18205`

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- yt-dlp
- yt-dlp-light
- yt-dlp-light.dist (yt-dlp-light.dist.dist)
- yt-dlp.dist (yt-dlp.dist.dist)

### manual testing:
```bash
[nix-shell:~/.cache/nixpkgs-review/pr-460892-8]$ yt-dlp -t mkv https://www.youtube.com/watch?v=WGw6UQM31zA
[youtube] Extracting URL: https://www.youtube.com/watch?v=WGw6UQM31zA
[youtube] WGw6UQM31zA: Downloading webpage
[youtube] WGw6UQM31zA: Downloading tv client config
[youtube] WGw6UQM31zA: Downloading player 1898687b-main
[youtube] WGw6UQM31zA: Downloading tv player API JSON
[youtube] WGw6UQM31zA: Downloading android sdkless player API JSON
[youtube] [jsc:deno] Solving JS challenges using deno
[info] WGw6UQM31zA: Downloading 1 format(s): 248+251
[download] Sleeping 4.00 seconds as required by the site...
[download] Destination: GraphDynamics.jl： Efficient, scalable neuronal dynamics ｜ Protter ｜ JuliaCon Global 2025 [WGw6UQM31zA].f248.webm
[download] 100% of   45.86MiB in 00:00:08 at 5.23MiB/s
[download] Destination: GraphDynamics.jl： Efficient, scalable neuronal dynamics ｜ Protter ｜ JuliaCon Global 2025 [WGw6UQM31zA].f251.webm
[download] 100% of   17.94MiB in 00:00:02 at 6.66MiB/s
[Merger] Merging formats into "GraphDynamics.jl： Efficient, scalable neuronal dynamics ｜ Protter ｜ JuliaCon Global 2025 [WGw6UQM31zA].mkv"
Deleting original file GraphDynamics.jl： Efficient, scalable neuronal dynamics ｜ Protter ｜ JuliaCon Global 2025 [WGw6UQM31zA].f248.webm (pass -k to keep)
Deleting original file GraphDynamics.jl： Efficient, scalable neuronal dynamics ｜ Protter ｜ JuliaCon Global 2025 [WGw6UQM31zA].f251.webm (pass -k to keep)
[VideoRemuxer] Not remuxing media file "GraphDynamics.jl： Efficient, scalable neuronal dynamics ｜ Protter ｜ JuliaCon Global 2025 [WGw6UQM31zA].mkv"; already is in target format mkv

[nix-shell:~/.cache/nixpkgs-review/pr-460892-8]$
  
```
