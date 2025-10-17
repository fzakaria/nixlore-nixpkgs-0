From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ollama: 0.12.3 -> 0.12.5
Date: Fri, 17 Oct 2025 03:34:32 +0000
Message-ID: <452000.c3413694246@nixpkgs.nixlore.dev>
In-Reply-To: <452000@nixpkgs.nixlore.dev>
References: <452000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452000#issuecomment-3413694246
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming you're talking about `ollama-rocm`, not darwin. `ollama-rocm` fails to build on current master with the same error, so it seems that the problem isn't with the ollama update, but with the `rocmPackages` libs, probably `rocblas` in particular.
