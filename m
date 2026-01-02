From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: protoc-gen-js
Date: Fri, 02 Jan 2026 16:26:03 +0000
Message-ID: <475586.c3705722784@nixpkgs.nixlore.dev>
In-Reply-To: <475586@nixpkgs.nixlore.dev>
References: <475586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475586#issuecomment-3705722784
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can gather, this seems similar to what is patched by https://github.com/abseil/abseil-cpp/pull/1739 🤔

Don't pay attention to my "fixes" above... They don't work; I'm really not familiar with `bazel` builds, and I am still trying to figure out how to patch the `abseil` library underneath.
