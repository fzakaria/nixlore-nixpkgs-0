From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudaPackages.cuda_tileiras: init
Date: Wed, 14 Oct 2026 21:07:33 +0000
Message-ID: <571916.c6178529610@nixpkgs.nixlore.dev>
In-Reply-To: <571916@nixpkgs.nixlore.dev>
References: <571916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571916#issuecomment-6178529610
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and force-pushed with a few fixups. Thanks for packaging this!
Let me know if the changes look okay. (I just used wrapProgramBinary to inject the CUDA_ROOT environment variable.)
Running some tests now to make sure it functions as expected.
EDIT: Tests are broken, working on fixing them now.
