From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-hypervisor: 52.0 -> 53.0
Date: Mon, 13 Jul 2026 16:27:11 +0000
Message-ID: <541406.c4960199139@nixpkgs.nixlore.dev>
In-Reply-To: <541406@nixpkgs.nixlore.dev>
References: <541406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541406#issuecomment-4960199139
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the full list of failures. I'm actually mid conversion of my systems from lix->nix, so in the future I'll likely not encounter these myself.

```
cloud-hypervisor-x86_64-linux> failures:
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_compressed_read_multi_queue
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_alignment_with_direct_io
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_alignment_without_direct_io
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_batch_mixed_requests
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_direct_io_write_read_roundtrip
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_large_sequential_io
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_punch_hole_completion
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_read_spanning_cluster_boundary
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_read_unallocated
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_sub_cluster_write
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_sub_sector_read_with_direct_io
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_sync_read_to_guest_memory
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_sync_write_from_guest_memory
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_write_after_punch_hole
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_write_read_roundtrip
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_write_zeroes_completion
cloud-hypervisor-x86_64-linux>     formats::qcow::engine_uring::unit_tests::test_qcow_async_write_zeroes_unallocated_overlay_with_backing_must_read_zero
cloud-hypervisor-x86_64-linux>     io_impl::async_io::uring_data_io::tests::uring_drop_drains_in_flight_operations
cloud-hypervisor-x86_64-linux>     io_impl::async_io::uring_data_io::tests::uring_queue_full_batch_completes_each_operation
cloud-hypervisor-x86_64-linux>     io_impl::async_io::uring_data_io::tests::uring_rejects_duplicate_user_data_for_metadata_ops
cloud-hypervisor-x86_64-linux>
cloud-hypervisor-x86_64-linux> test result: FAILED. 207 passed; 20 failed; 0 ignored; 0 measured; 8 filtered out; finished in 0.29s
```
