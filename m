From: "piyush-1337" <piyush-1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clice: init at 1.0.0
Date: Wed, 18 Nov 2026 11:07:42 +0000
Message-ID: <589075.c6976754387@nixpkgs.nixlore.dev>
In-Reply-To: <589075@nixpkgs.nixlore.dev>
References: <589075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589075#issuecomment-6976754387
X-GitHub-Login: piyush-1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yshui thanks for catching that. Added a wrapper similar to `clangd` that injects standard library paths via `llvmPackages.clang`.
