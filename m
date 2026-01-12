From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] onnxruntime: 1.22.2 -> 1.23.1
Date: Mon, 12 Jan 2026 00:18:10 +0000
Message-ID: <450587.c3736505474@nixpkgs.nixlore.dev>
In-Reply-To: <450587@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587#issuecomment-3736505474
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The CUDA build is failing though:

Downgrading `protobuf` to 21.12 (the version mentioned in [cmake/deps.txt](https://github.com/microsoft/onnxruntime/blob/a83fc4d58cb48eb68890dd689f94f28288cf2278/cmake/deps.txt#L40), seems to fix the CUDA build.
