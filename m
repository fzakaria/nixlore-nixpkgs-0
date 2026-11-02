From: "kaashmonee" <kaashmonee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.sglang: init at 0.5.22
Date: Mon, 02 Nov 2026 02:35:48 +0000
Message-ID: <582056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582056
X-GitHub-Login: kaashmonee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase and continuation of #525141 by @Prince213 (stalled since Aug 25; most of its deps have since merged).

Kept: sgl-deep-gemm, sglang-kernel (+parallel fix), sglang init — rebased onto master, sglang bumped 0.5.12.post1 -> 0.5.22.
Dropped: quack-kernels, tilelang, torch-memory-saver, smg-grpc-*, tokenspeed-mla/triton(-llvm), flash-attn-4, xgrammar bump — all already in master.
flashinfer: removed from buildInputs and patched out of pyproject (broken upstream, CUDA-only runtime extra).

Remaining before ready:
- [ ] modelscope marked insecure (optional ModelScope downloader; gate or allowInsecure)
- [ ] tokenspeed-mla 0.2.10 marked broken upstream
- [ ] full build + pythonImportsCheck on x86_64-linux with cudaSupport

Co-authored-by: Prince213 <noreply@github.com>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582056
base-commit: 5c9de89ec55bff981cb8da1a4ee92b10f1438ffc
