From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmfit: 1.1.10 -> 1.1.15
Date: Sat, 05 Sep 2026 09:11:17 +0000
Message-ID: <559823.c5550800511@nixpkgs.nixlore.dev>
In-Reply-To: <559823@nixpkgs.nixlore.dev>
References: <559823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559823#issuecomment-5550800511
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  llmfit> failures:
  llmfit> 
  llmfit> ---- plan::tests::test_moe_offload_is_not_faster_than_gpu stdout ----
  llmfit> 
  llmfit> thread 'plan::tests::test_moe_offload_is_not_faster_than_gpu' (9061) panicked at llmfit-core/src/plan.rs:1476:9:
  llmfit> MoE offload 105.44861711754686 should be slower than full GPU 102.28448275862073
  llmfit> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  llmfit> 
  llmfit> 
  llmfit> failures:
  llmfit>     plan::tests::test_moe_offload_is_not_faster_than_gpu
  llmfit> 
  llmfit> test result: FAILED. 701 passed; 1 failed; 1 ignored; 0 measured; 0 filtered out; finished in 1.65s

```
