From: "0y2k" <0y2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: Use passthru.llamaCppSrc
Date: Sat, 29 Aug 2026 11:09:01 +0000
Message-ID: <555713.c5461993239@nixpkgs.nixlore.dev>
In-Reply-To: <555713@nixpkgs.nixlore.dev>
References: <555713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555713#issuecomment-5461993239
X-GitHub-Login: 0y2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why would anyone want to do this?

Sorry for late answering.
Since `ollama` releases updates very frequently, I personally use an overlay to stay on the latest version.
However, because the `llama.cpp` version is hardcoded in `postPatch`, updating it currently requires copy-pasting the entire `postPatch` script in the overlay just to change the version string.
