From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: 52.0 -> 53.0
Date: Mon, 13 Jul 2026 14:09:37 +0000
Message-ID: <541406.c4958850778@nixpkgs.nixlore.dev>
In-Reply-To: <541406@nixpkgs.nixlore.dev>
References: <541406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541406#issuecomment-4958850778
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541406`
Commit: `7196eaeb1fabd9138b07de35aa4ad799d54fc116`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cloud-hypervisor

---

cloud-hypervisor
<pre>    formats::qcow::engine_uring::unit_tests::test_qcow_async_direct_io_write_read_roundtrip
    formats::qcow::engine_uring::unit_tests::test_qcow_async_large_sequential_io
    formats::qcow::engine_uring::unit_tests::test_qcow_async_punch_hole_completion
    formats::qcow::engine_uring::unit_tests::test_qcow_async_read_spanning_cluster_boundary
    formats::qcow::engine_uring::unit_tests::test_qcow_async_read_unallocated
    formats::qcow::engine_uring::unit_tests::test_qcow_async_sub_cluster_write
    formats::qcow::engine_uring::unit_tests::test_qcow_async_sub_sector_read_with_direct_io
    formats::qcow::engine_uring::unit_tests::test_qcow_async_sync_read_to_guest_memory
    formats::qcow::engine_uring::unit_tests::test_qcow_async_sync_write_from_guest_memory
    formats::qcow::engine_uring::unit_tests::test_qcow_async_write_after_punch_hole
    formats::qcow::engine_uring::unit_tests::test_qcow_async_write_read_roundtrip
    formats::qcow::engine_uring::unit_tests::test_qcow_async_write_zeroes_completion
    formats::qcow::engine_uring::unit_tests::test_qcow_async_write_zeroes_unallocated_overlay_with_backing_must_read_zero
    io_impl::async_io::uring_data_io::tests::uring_drop_drains_in_flight_operations
    io_impl::async_io::uring_data_io::tests::uring_queue_full_batch_completes_each_operation
    io_impl::async_io::uring_data_io::tests::uring_rejects_duplicate_user_data_for_metadata_ops

test result: FAILED. 207 passed; 20 failed; 0 ignored; 0 measured; 8 filtered out; finished in 0.29s

error: test failed, to rerun pass `-p block --lib`</pre>
