From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.tensorflow: set libtensorflow to null after its removal
Date: Thu, 08 Oct 2026 10:25:32 +0000
Message-ID: <571628.c6057827947@nixpkgs.nixlore.dev>
In-Reply-To: <571628@nixpkgs.nixlore.dev>
References: <571628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571628#issuecomment-6057827947
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, here are the 5 reverse dependencies closure of `tensorflow`: https://hackage.haskell.org/package/tensorflow/reverse/verbose.
Also, last commit of `tensorflow` dates back to 2023, and [its repository has since been archived last March](https://github.com/tensorflow/haskell).
Maybe related to the removal of the underlying `libtensorflow` library.
