From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Tue, 12 May 2026 20:44:09 +0000
Message-ID: <518204.c4434631386@nixpkgs.nixlore.dev>
In-Reply-To: <518204@nixpkgs.nixlore.dev>
References: <518204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518204#issuecomment-4434631386
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People can just read this PR if they really care... You don't see any other comment this unimportant taking up so much space.

If you want to have these flags enabled then you should follow what conditions they used upstream and allow users to overwrite them with attrs. These flags should probably also be near the end where the reset of them are.

https://github.com/ggml-org/llama.cpp/tree/master/.devops
