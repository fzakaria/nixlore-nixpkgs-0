From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sat, 15 Nov 2025 11:19:49 +0000
Message-ID: <461884.c3536381588@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3536381588
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some maybe relevant information: For x86_64-linux builds, I use a vm (I'm on an aarch64 Mac) that I have built via `github:cpick/nix-rosetta-builder`. That _should not_ be a reason for this issue, but I did have problems with rosetta, especially under linux before, so perhaps this is part of the reason for this problem. It does however look different than the issues I had with rosetta in the past, as those have always been crashes in binary code, or code hangs, never something like an import package missing.
