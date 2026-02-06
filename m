From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/llama-cpp: support model presets
Date: Fri, 06 Feb 2026 15:29:47 +0000
Message-ID: <487436.c3861065329@nixpkgs.nixlore.dev>
In-Reply-To: <487436@nixpkgs.nixlore.dev>
References: <487436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487436#issuecomment-3861065329
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont think we need to map all llama's.cpp flags to nix, which adds maintainance overhead, complexity etc. It's already possible to pass --model-preset via `extraFlags`.
