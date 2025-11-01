From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: relax disallowedRequisites to disallowedReferences to fix cuda build
Date: Sat, 01 Nov 2025 02:20:58 +0000
Message-ID: <457391.c3475459675@nixpkgs.nixlore.dev>
In-Reply-To: <457391@nixpkgs.nixlore.dev>
References: <457391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457391#issuecomment-3475459675
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I misunderstand something - but onnxruntime shouldn't depend on nvcc at runtime, should it? As far as I understand cuda_nvcc depending on gcc at runtime is fine, but onnxruntime depending on nvcc at runtime is not, its in `nativeBuildInputs` there afterall
