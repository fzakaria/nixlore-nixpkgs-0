From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: CMake project using CUDA always rebuilds all targets
Date: Mon, 11 Aug 2025 20:24:36 +0000
Message-ID: <432646.c3176786246@nixpkgs.nixlore.dev>
In-Reply-To: <432646@nixpkgs.nixlore.dev>
References: <432646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432646#issuecomment-3176786246
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works with `staging-next`! All the time to setup the reproducer and the issue: wasted 😆 But the other issue was hard to find because it doesn't have cuda, make, or cmake in the title, which is looked for. But `gcc`, of course..

When will the fix land in `unstable`?
