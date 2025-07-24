From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: 2.26.2 -> 2.27.6
Date: Thu, 24 Jul 2025 09:16:14 +0000
Message-ID: <427804.c3112698647@nixpkgs.nixlore.dev>
In-Reply-To: <427804@nixpkgs.nixlore.dev>
References: <427804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427804#issuecomment-3112698647
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427804`
Commit: `062111491fd43c19efcf7955572454ab24775820`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- opensplatWithCuda
- python312Packages.torchWithCuda
- python312Packages.torchWithCuda.cxxdev
- python312Packages.torchWithCuda.dev
- python312Packages.torchWithCuda.dist
- python312Packages.torchWithCuda.lib
- python313Packages.torchWithCuda
- python313Packages.torchWithCuda.cxxdev
- python313Packages.torchWithCuda.dev
- python313Packages.torchWithCuda.dist
- python313Packages.torchWithCuda.lib

  :white_check_mark: 18 packages built:

- cudaPackages.nccl
- cudaPackages.nccl.dev
- cudaPackages_11.nccl
- cudaPackages_11.nccl.dev
- python312Packages.cupy
- python312Packages.cupy.dist
- python312Packages.jax-cuda12-pjrt
- python312Packages.jax-cuda12-plugin
- python312Packages.torchaudio-bin
- python312Packages.torchaudio-bin.dist
- python312Packages.torchvision-bin
- python312Packages.torchvision-bin.dist
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.torchaudio-bin
- python313Packages.torchaudio-bin.dist
- python313Packages.torchvision-bin
- python313Packages.torchvision-bin.dist

---

Error logs: `x86_64-linux`

python312Packages.torchWithCuda
<pre>ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 70972; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 73796; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 73917; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 79673; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 79794; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 92498; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 92619; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 95104; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 95224; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 98269; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 98390; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 100868; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 100988; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 103812; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 103933; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 109689; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ptxas /build/tmpxft_000049c9_00000000-10_RowwiseScaledMM.compute_90.ptx, line 109810; warning : Advisory: '.multicast::cluster' modifier on instruction 'cp.async.bulk{.tensor}' should be used on .target 'sm_90a/sm_100a/sm_101a' instead of .target 'sm_90' as this feature is expected to have substantially reduced performance on some future architectures
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.torchWithCuda
<pre>/build/pytorch/aten/src/ATen/core/IListRef_inl.h:171:13: warning: possibly dangling reference to a temporary [-Wdangling-reference]
  171 |     const auto& ivalue = (*it).get();
      |             ^~~~~~
/build/pytorch/aten/src/ATen/core/IListRef_inl.h:171:33: note: the temporary was destroyed at the end of the full expression ‘(& it)->c10::impl::ListIterator<std::optional<at::Tensor>, __gnu_cxx::__normal_iterator<c10::IValue*, std::vector<c10::IValue> > >::operator*().c10::impl::ListElementReference<std::optional<at::Tensor>, __gnu_cxx::__normal_iterator<c10::IValue*, std::vector<c10::IValue> > >::get()’
  171 |     const auto& ivalue = (*it).get();
      |                      ~~~~~~~~~~~^~
/build/pytorch/aten/src/ATen/core/dispatch/DispatchKeyExtractor.h: In lambda function:
/build/pytorch/aten/src/ATen/core/dispatch/DispatchKeyExtractor.h:155:24: warning: possibly dangling reference to a temporary [-Wdangling-reference]
  155 |         for (const at::Tensor& tensor : ivalue.toTensorList()) {
      |                        ^~~~~~
/build/pytorch/aten/src/ATen/core/dispatch/DispatchKeyExtractor.h:155:53: note: the temporary was destroyed at the end of the full expression ‘__for_begin .c10::impl::ListIterator<at::Tensor, __gnu_cxx::__normal_iterator<c10::IValue*, std::vector<c10::IValue> > >::operator*().c10::impl::ListElementReference<at::Tensor, __gnu_cxx::__normal_iterator<c10::IValue*, std::vector<c10::IValue> > >::operator std::conditional_t<true, const at::Tensor&, at::Tensor>()’
  155 |         for (const at::Tensor& tensor : ivalue.toTensorList()) {
      |                                                     ^

[3642/7609] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/native/cuda/ActivationGeluKernel.cu.o
[3643/7609] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/cuda/cub-RadixSortKeys.cu.o
[3644/7609] Building CUDA object caffe2/CMakeFiles/torch_cuda.dir/__/aten/src/ATen/cuda/cub-RadixSortPairs.cu.o
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
