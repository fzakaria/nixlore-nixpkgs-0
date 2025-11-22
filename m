From: "CodedNil" <CodedNil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add `syncModels` to remove models not defined in `loadModels`
Date: Sat, 22 Nov 2025 14:15:11 +0000
Message-ID: <463358.c3566748495@nixpkgs.nixlore.dev>
In-Reply-To: <463358@nixpkgs.nixlore.dev>
References: <463358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463358#issuecomment-3566748495
X-GitHub-Login: CodedNil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to work for me, but if it's got nothing to remove it seems to try to remove an empty string which errors. Other than that as far as I can tell this works. Downloaded a model that exists alongside a request for one that doesn't just fine.

```
Nov 22 14:08:38 ratatoskr ollama-model-loader-start[217110]: declared models regex: ServiceNow-AI\/Apriel-1\.5-15b-Thinker:Q4_K_M|rwxproject\/nemotron-nano-9b-v2-q4_k_m|qwen3:4b|qwen3:1\.7b|deepseek-ocr
Nov 22 14:08:38 ratatoskr ollama-model-loader-start[217110]: removing:
Nov 22 14:08:38 ratatoskr ollama-model-loader-start[217123]: [87B blob data]
Nov 22 14:08:38 ratatoskr ollama-model-loader-start[217123]: Error: name "" is invalid
```
