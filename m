From: "jzila" <jzila@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ctranslate2: move to by-name, cleanup, fix CMake 4 compatibility
Date: Tue, 07 Oct 2025 14:11:57 +0000
Message-ID: <449460.c3377087181@nixpkgs.nixlore.dev>
In-Reply-To: <449460@nixpkgs.nixlore.dev>
References: <449460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449460#issuecomment-3377087181
X-GitHub-Login: jzila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this address the `third_party/cpu_features/CMakeLists.txt` and `third_party/ruy/third_party/cpuinfo/deps/clog/CMakeLists.txt` CMake version issues as well? I had to patch those on my fork: https://github.com/jzila/nixpkgs/commit/a4131e5913e6d5ca4888aee10c6fc84ca73fa652
