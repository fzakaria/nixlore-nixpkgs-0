From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 7704 -> 7767
Date: Mon, 19 Jan 2026 00:03:32 +0000
Message-ID: <481224.c3765905761@nixpkgs.nixlore.dev>
In-Reply-To: <481224@nixpkgs.nixlore.dev>
References: <481224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481224#issuecomment-3765905761
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7736 removed the curl dep and needs openssl now so this may have broken fetching models from hf/urls.

https://github.com/ggml-org/llama.cpp/commit/516a4ca9b5f2fa72c2a71f412929a67cf76a6213
