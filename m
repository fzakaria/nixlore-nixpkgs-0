From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.27.1 -> 1.32.0
Date: Thu, 12 Nov 2026 01:46:06 +0000
Message-ID: <547208.c6811942897@nixpkgs.nixlore.dev>
In-Reply-To: <547208@nixpkgs.nixlore.dev>
References: <547208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547208#issuecomment-6811942897
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112014606.EAgg2MBfWRmtu4yXBGbL33Mxo0xXXnCUQOOuIshDDxE@z>

Why do we need to vendor the CUDA architecture gating changes? It was indirectly picked up upstream. I'd only vendor it if there's a pressing need or regression that can't wait for a new upstream release.
