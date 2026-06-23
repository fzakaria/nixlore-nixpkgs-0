From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 9608 -> 9747
Date: Tue, 23 Jun 2026 03:45:04 +0000
Message-ID: <533974.r4549819721@nixpkgs.nixlore.dev>
In-Reply-To: <533974@nixpkgs.nixlore.dev>
References: <533974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533974#pullrequestreview-4549819721
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We will need to adjust build instructions for UI to set `LLAMA_BUILD_NUMBER` envvar when running `npm run build`, otherwise the new `build.json` will not include the actual version number. See [here](https://github.com/ggml-org/llama.cpp/blob/dec5ca5577d6042b4e870fadf4087c5b9b8d3a70/tools/ui/scripts/vite-plugin-build-info.ts#L11).
