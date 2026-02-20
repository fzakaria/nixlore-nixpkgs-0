From: "Eoghanmc22" <Eoghanmc22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: fix rocm build
Date: Fri, 20 Feb 2026 00:05:53 +0000
Message-ID: <487987.c3930830870@nixpkgs.nixlore.dev>
In-Reply-To: <487987@nixpkgs.nixlore.dev>
References: <487987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487987#issuecomment-3930830870
X-GitHub-Login: Eoghanmc22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to get this but i ran into this runtime error when i tried to serve a model:

ImportError: Rocm platform requires upstream flash-attn to be installed. Please install flash-attn first.

I tried to install the flash-attn python package, but the one thats packaged in nixpkgs only seems to support cuda?
