From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 6981 -> 7342
Date: Wed, 10 Dec 2025 03:44:07 +0000
Message-ID: <469472.c3635228047@nixpkgs.nixlore.dev>
In-Reply-To: <469472@nixpkgs.nixlore.dev>
References: <469472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469472#issuecomment-3635228047
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried this on `x86_64-darwin` using:
```sh
nix shell 'github:NixOS/nixpkgs/pull/469472/head#llama-cpp-vulkan'
```
Built successfully, and I seem to be able to run Qwen3-Next-80B-A3B-Instruct with it. Of course, it runs incredibly, unusably _slowly_ at the settings I have to use to get Qwen3-Next to work on my 8GB potato GPU (and the fact that it's a new model and probably isn't fully optimized in `llama.cpp` yet doesn't help either), but it does technically _run_, with a model that confirms I'm on the new version. (Something like Qwen3-4B-Instruct-2507 runs much more reasonably.)
