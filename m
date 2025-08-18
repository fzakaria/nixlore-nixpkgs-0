From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: fix builds with vulkanSupport
Date: Mon, 18 Aug 2025 15:58:02 +0000
Message-ID: <434368.c3197507689@nixpkgs.nixlore.dev>
In-Reply-To: <434368@nixpkgs.nixlore.dev>
References: <434368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434368#issuecomment-3197507689
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, `llama.cpp` has fixed its version of this issue upstream in <https://github.com/ggml-org/llama.cpp/pull/15352>. Should be safe to remove `disable_bfloat16.patch` as soon as `llama-cpp` is updated to version 6190 or later. I'm working on getting that same change upstreamed into `whisper.cpp` in <https://github.com/ggml-org/whisper.cpp/issues/3382>, which should render this PR obsolete too.
