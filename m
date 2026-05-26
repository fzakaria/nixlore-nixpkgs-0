From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Tue, 26 May 2026 16:43:29 +0000
Message-ID: <524150.c4546352077@nixpkgs.nixlore.dev>
In-Reply-To: <524150@nixpkgs.nixlore.dev>
References: <524150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524150#issuecomment-4546352077
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg not working, so I built manually with `nixpkgs-review`:

```
--------- Report for 'x86_64-linux' ---------
3 packages marked as broken and skipped:
haskellPackages.llama-cpp-hs haskellPackages.llama-cpp-hs.doc local-ai

7 packages built:
llama-cpp llama-cpp-rocm llama-cpp-vulkan nixpkgs-manual ramalama ramalama.dist tabby
```
