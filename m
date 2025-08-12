From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pocket-id.frontend (aarch64-linux, RPI4, Lix)
Date: Tue, 12 Aug 2025 21:43:44 +0000
Message-ID: <433152.c3181126585@nixpkgs.nixlore.dev>
In-Reply-To: <433152@nixpkgs.nixlore.dev>
References: <433152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433152#issuecomment-3181126585
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely unrelated to PNPM and Nix, the same commands work on my x86_64-linux machine, but not on our aarch64-linux RPI4:
```bash
mkdir rollup-issue && cd rollup-issue
npm init -y
npm install rollup@4.46.2
npx rollup --version
# on x86_64-linux: rollup v4.46.2
# on aarch64-linux: zsh: illegal hardware instruction (core dumped)  npx rollup --version
```
