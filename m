From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: disable cuda-llvm support on Darwin
Date: Mon, 15 Jun 2026 14:08:08 +0000
Message-ID: <531960.r4498123985@nixpkgs.nixlore.dev>
In-Reply-To: <531960@nixpkgs.nixlore.dev>
References: <531960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531960#pullrequestreview-4498123985
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd like to know why we're building with an unwrapped clang? That sounds wrong.

I agree that it makes sense to disable any cuda support on darwin. Your changes disable the cuda-llvm feature independently of platform though?

(Please also reword the commit title to summarise the change rather than the intended effect.)
