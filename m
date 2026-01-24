From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-cpp.service: add support for --models-dir flag
Date: Sat, 24 Jan 2026 19:36:38 +0000
Message-ID: <477593.c3795397574@nixpkgs.nixlore.dev>
In-Reply-To: <477593@nixpkgs.nixlore.dev>
References: <477593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477593#issuecomment-3795397574
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what about the `--models-preset` suggestion ? Is it left as a follow up or for someone else ?
Also I wonder (even before this PR) if the asserts aren't too restrictive. Now that we have --presets and even with the `--hf` options there are several ways to have llama-server working without having to specify `model`
