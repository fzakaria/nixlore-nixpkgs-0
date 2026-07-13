From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: 52.0 -> 53.0
Date: Mon, 13 Jul 2026 14:12:52 +0000
Message-ID: <541406.c4958884148@nixpkgs.nixlore.dev>
In-Reply-To: <541406@nixpkgs.nixlore.dev>
References: <541406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541406#issuecomment-4958884148
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failed with the same error.

```
cloud-hypervisor-x86_64-linux> ---- formats::qcow::engine_uring::unit_tests::test_qcow_async_read_spanning_cluster_boundary stdout ----
cloud-hypervisor-x86_64-linux>
cloud-hypervisor-x86_64-linux> thread 'formats::qcow::engine_uring::unit_tests::test_qcow_async_read_spanning_cluster_boundary' (5251) panicked at block/src/formats/qcow/mod.rs:128:52:
cloud-hypervisor-x86_64-linux> called `Result::unwrap()` on an `Err` value: BlockError { kind: Io, source: Some(NewAsyncIo(Os { code: 38, kind: Unsupported, message: "Function not implemented" })), ctx: None }
```

Re-running on a different host config.
