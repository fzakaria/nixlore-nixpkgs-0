From: "MelihDarcanxyz" <MelihDarcanxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-torch-geometric
Date: Wed, 03 Sep 2025 21:59:10 +0000
Message-ID: <439992.c3250947724@nixpkgs.nixlore.dev>
In-Reply-To: <439992@nixpkgs.nixlore.dev>
References: <439992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439992#issuecomment-3250947724
X-GitHub-Login: MelihDarcanxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
test/test_edge_index.py::test_torch_sparse_spmm[undirected--min-cpu] [33mSKIPPED[0m
test/test_edge_index.py::test_torch_sparse_spmm[undirected--max-cpu] [33mSKIPPED[0m
test/test_edge_index.py::test_torch_sparse_spmm[undirected-transpose-sum-cpu] [33mSKIPPED[0m
test/test_edge_index.py::test_torch_sparse_spmm[undirected-transpose-mean-cpu] [33mSKIPPED[0m
test/test_edge_index.py::test_torch_sparse_spmm[undirected-transpose-amin-cpu] [33mSKIPPED[0m
test/test_edge_index.py::test_torch_sparse_spmm[undirected-transpose-amax-cpu] [33mSKIPPED[0m
test/test_edge_index.py::test_torch_sparse_spmm[undirected-transpose-add-cpu] [33mSKIPPED[0m
test/test_edge_index.py::test_torch_sparse_spmm[undirected-transpose-min-cpu] [33mSKIPPED[0m
test/test_edge_index.py::test_torch_sparse_spmm[undirected-transpose-max-cpu] [33mSKIPPED[0m
test/test_edge_index.py::test_torch_spmm[directed--sum-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed--mean-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed--amin-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed--amax-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed--add-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed--min-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed--max-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed-transpose-sum-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed-transpose-mean-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed-transpose-amin-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed-transpose-amax-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed-transpose-add-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed-transpose-min-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[directed-transpose-max-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected--sum-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected--mean-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected--amin-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected--amax-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected--add-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected--min-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected--max-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected-transpose-sum-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected-transpose-mean-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected-transpose-amin-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected-transpose-amax-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected-transpose-add-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected-transpose-min-cpu] [32mPASSED[0m
test/test_edge_index.py::test_torch_spmm[undirected-transpose-max-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--sum-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--sum-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--mean-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--mean-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--amin-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--amin-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--amax-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--amax-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--add-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--add-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--min-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--min-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--max-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed--max-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-sum-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-sum-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-mean-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-mean-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-amin-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-amin-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-amax-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-amax-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-add-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-add-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-min-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-min-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-max-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[directed-transpose-max-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--sum-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--sum-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--mean-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--mean-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--amin-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--amin-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--amax-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--amax-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--add-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--add-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--min-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--min-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--max-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected--max-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-sum-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-sum-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-mean-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-mean-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-amin-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-amin-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-amax-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-amax-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-add-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-add-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-min-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-min-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-max-enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spmm[undirected-transpose-max-disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed--sum-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed--mean-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed--amin-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed--amax-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed--add-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed--min-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed--max-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed-transpose-sum-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed-transpose-mean-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed-transpose-amin-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed-transpose-amax-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed-transpose-add-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed-transpose-min-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[directed-transpose-max-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected--sum-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected--mean-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected--amin-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected--amax-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected--add-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected--min-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected--max-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected-transpose-sum-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected-transpose-mean-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected-transpose-amin-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected-transpose-amax-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected-transpose-add-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected-transpose-min-cpu] [32mPASSED[0m
test/test_edge_index.py::test_spspmm[undirected-transpose-max-cpu] [32mPASSED[0m
test/test_edge_index.py::test_matmul[enable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_matmul[disable_extensions-cpu] [32mPASSED[0m
test/test_edge_index.py::test_sparse_row_narrow[int64-cpu] [32mPASSED[0m
test/test_edge_index.py::test_sparse_row_narrow[int32-cpu] [32mPASSED[0m
test/test_edge_index.py::test_sparse_col_narrow[int64-cpu] [32mPASSED[0m
test/test_edge_index.py::test_sparse_col_narrow[int32-cpu] [32mPASSED[0m
test/test_edge_index.py::test_sparse_resize[int64-cpu] [32mPASSED[0m
test/test_edge_index.py::test_sparse_resize[int32-cpu] [32mPASSED[0m
test/test_edge_index.py::test_to_list [32mPASSED[0m
test/test_edge_index.py::test_numpy [32mPASSED[0m
test/test_edge_index.py::test_global_mapping[int64-cpu] [32mPASSED[0m
test/test_edge_index.py::test_global_mapping[int32-cpu] [32mPASSED[0m
test/test_edge_index.py::test_to_vector[int64-cpu] [32mPASSED[0m
test/test_edge_index.py::test_to_vector[int32-cpu] [32mPASSED[0m
test/test_edge_index.py::test_save_and_load[int64-cpu] [32mPASSED[0m
test/test_edge_index.py::test_save_and_load[int32-cpu] [32mPASSED[0m
test/test_edge_index.py::test_data_loader[False-0-int64] [32mPASSED[0m
test/test_edge_index.py::test_data_loader[False-0-int32] [32mPASSED[0m
test/test_edge_index.py::test_data_loader[False-2-int64] [32mPASSED[0m
test/test_edge_index.py::test_data_loader[False-2-int32] [32mPASSED[0m
test/test_edge_index.py::test_data_loader[True-0-int64] [32mPASSED[0m
test/test_edge_index.py::test_data_loader[True-0-int32] [32mPASSED[0m
test/test_edge_index.py::test_data_loader[True-2-int64] [32mPASSED[0m
test/test_edge_index.py::test_data_loader[True-2-int32] [32mPASSED[0m
test/test_edge_index.py::test_torch_script [32mPASSED[0m
test/test_edge_index.py::test_compile_basic [33mSKIPPED[0m (Package torch==2.3
not found)
test/test_edge_index.py::test_compile_create_edge_index [33mSKIPPED[0m (Package
torch==2.3 not found)
test/test_experimental.py::test_experimental_mode[disable_dynamic_shapes] [32mPASSED[0m
test/test_home.py::test_home [32mPASSED[0m
test/test_index.py::test_basic[int64-cpu] [32mPASSED[0m
test/test_index.py::test_basic[int32-cpu] [32mPASSED[0m
test/test_index.py::test_identity[int64-cpu] [32mPASSED[0m
test/test_index.py::test_identity[int32-cpu] [32mPASSED[0m
test/test_index.py::test_validate [32mPASSED[0m
test/test_index.py::test_fill_cache_[int64-cpu] [32mPASSED[0m
test/test_index.py::test_fill_cache_[int32-cpu] [32mPASSED[0m
test/test_index.py::test_dim_resize[int64-cpu] [32mPASSED[0m
test/test_index.py::test_dim_resize[int32-cpu] [32mPASSED[0m
test/test_index.py::test_clone[int64-cpu] [32mPASSED[0m
test/test_index.py::test_clone[int32-cpu] [32mPASSED[0m
test/test_index.py::test_to_function[int64-cpu] [32mPASSED[0m
test/test_index.py::test_to_function[int32-cpu] [32mPASSED[0m
test/test_index.py::test_cpu_cuda[int64] [33mSKIPPED[0m (CUDA not available)
test/test_index.py::test_cpu_cuda[int32] [33mSKIPPED[0m (CUDA not available)
test/test_index.py::test_share_memory[int64-cpu] [32mPASSED[0m
test/test_index.py::test_share_memory[int32-cpu] [32mPASSED[0m
test/test_index.py::test_pin_memory[int64] [33mSKIPPED[0m (CUDA not available)
test/test_index.py::test_pin_memory[int32] [33mSKIPPED[0m (CUDA not available)
test/test_index.py::test_contiguous[int64-cpu] [32mPASSED[0m
test/test_index.py::test_contiguous[int32-cpu] [32mPASSED[0m
test/test_index.py::test_sort[int64-cpu] [32mPASSED[0m
test/test_index.py::test_sort[int32-cpu] [32mPASSED[0m
test/test_index.py::test_sort_stable[int64-cpu] [32mPASSED[0m
test/test_index.py::test_sort_stable[int32-cpu] [32mPASSED[0m
test/test_index.py::test_cat[int64-cpu] [32mPASSED[0m
test/test_index.py::test_cat[int32-cpu] [32mPASSED[0m
test/test_index.py::test_flip[int64-cpu] [32mPASSED[0m
test/test_index.py::test_flip[int32-cpu] [32mPASSED[0m
test/test_index.py::test_index_select[int64-cpu] [32mPASSED[0m
test/test_index.py::test_index_select[int32-cpu] [32mPASSED[0m
test/test_index.py::test_narrow[int64-cpu] [32mPASSED[0m
test/test_index.py::test_narrow[int32-cpu] [32mPASSED[0m
test/test_index.py::test_getitem[int64-cpu] [32mPASSED[0m
test/test_index.py::test_getitem[int32-cpu] [32mPASSED[0m
test/test_index.py::test_add[int64-cpu] [32mPASSED[0m
test/test_index.py::test_add[int32-cpu] [32mPASSED[0m
test/test_index.py::test_sub[int64-cpu] [32mPASSED[0m
test/test_index.py::test_sub[int32-cpu] [32mPASSED[0m
test/test_index.py::test_to_list [32mPASSED[0m
test/test_index.py::test_numpy [32mPASSED[0m
test/test_index.py::test_save_and_load[int64-cpu] [32mPASSED[0m
test/test_index.py::test_save_and_load[int32-cpu] [32mPASSED[0m
test/test_index.py::test_data_loader[False-0-int64] [32mPASSED[0m
test/test_index.py::test_data_loader[False-0-int32] [32mPASSED[0m
test/test_index.py::test_data_loader[False-2-int64] [32mPASSED[0m
test/test_index.py::test_data_loader[False-2-int32] [32mPASSED[0m
test/test_index.py::test_data_loader[True-0-int64] [32mPASSED[0m
test/test_index.py::test_data_loader[True-0-int32] [32mPASSED[0m
test/test_index.py::test_data_loader[True-2-int64] [32mPASSED[0m
test/test_index.py::test_data_loader[True-2-int32] [32mPASSED[0m
test/test_inspector.py::test_eval_type [32mPASSED[0m
test/test_inspector.py::test_inspector_sage_conv [32mPASSED[0m
test/test_inspector.py::test_inspector_gat_conv [32mPASSED[0m
test/test_inspector.py::test_get_params_from_method_call [32mPASSED[0m
test/test_isinstance.py::test_basic [32mPASSED[0m
test/test_isinstance.py::test_compile [32mPASSED[0m
test/test_seed.py::test_seed_everything [32mPASSED[0m
test/test_typing.py::test_edge_type_str [32mPASSED[0m
test/test_warnings.py::test_warn [32mPASSED[0m
test/test_warnings.py::test_no_warn_if_compiling [32mPASSED[0m
test/testing/test_decorators.py::test_enable_extensions [32mPASSED[0m
test/testing/test_decorators.py::test_disable_extensions [32mPASSED[0m
test/transforms/test_add_metapaths.py::test_add_metapaths [32mPASSED[0m
test/transforms/test_add_metapaths.py::test_add_metapaths_max_sample [32mPASSED[0m
test/transforms/test_add_metapaths.py::test_add_weighted_metapaths [32mPASSED[0m
test/transforms/test_add_metapaths.py::test_add_random_metapaths [32mPASSED[0m
test/transforms/test_add_positional_encoding.py::test_add_laplacian_eigenvector_pe [33mSKIPPED[0m
test/transforms/test_add_positional_encoding.py::test_eigenvector_permutation_invariance [33mSKIPPED[0m
test/transforms/test_add_positional_encoding.py::test_add_random_walk_pe [32mPASSED[0m
test/transforms/test_add_remaining_self_loops.py::test_add_remaining_self_loops [32mPASSED[0m
test/transforms/test_add_remaining_self_loops.py::test_add_remaining_self_loops_all_loops_exist [32mPASSED[0m
test/transforms/test_add_remaining_self_loops.py::test_hetero_add_remaining_self_loops [32mPASSED[0m
test/transforms/test_add_self_loops.py::test_add_self_loops [32mPASSED[0m
test/transforms/test_add_self_loops.py::test_add_self_loops_with_existing_self_loops [32mPASSED[0m
test/transforms/test_add_self_loops.py::test_hetero_add_self_loops [32mPASSED[0m
test/transforms/test_cartesian.py::test_cartesian [32mPASSED[0m
test/transforms/test_center.py::test_center [32mPASSED[0m
test/transforms/test_compose.py::test_compose [32mPASSED[0m
test/transforms/test_compose.py::test_compose_data_list [32mPASSED[0m
test/transforms/test_compose.py::test_compose_filters [32mPASSED[0m
test/transforms/test_constant.py::test_constant [32mPASSED[0m
test/transforms/test_delaunay.py::test_delaunay [33mSKIPPED[0m (Package scipy
not found)
test/transforms/test_distance.py::test_distance [32mPASSED[0m
test/transforms/test_face_to_edge.py::test_face_to_edge [32mPASSED[0m
test/transforms/test_feature_propagation.py::test_feature_propagation [32mPASSED[0m
test/transforms/test_fixed_points.py::test_fixed_points [32mPASSED[0m
test/transforms/test_gcn_norm.py::test_gcn_norm [32mPASSED[0m
test/transforms/test_gdc.py::test_gdc [33mSKIPPED[0m (Package numba not found)
test/transforms/test_generate_mesh_normals.py::test_generate_mesh_normals [32mPASSED[0m
test/transforms/test_grid_sampling.py::test_grid_sampling [33mSKIPPED[0m
test/transforms/test_half_hop.py::test_half_hop [32mPASSED[0m
test/transforms/test_knn_graph.py::test_knn_graph [33mSKIPPED[0m (Package
torch_cluster not found)
test/transforms/test_laplacian_lambda_max.py::test_laplacian_lambda_max [33mSKIPPED[0m
test/transforms/test_largest_connected_components.py::test_largest_connected_components [33mSKIPPED[0m
test/transforms/test_line_graph.py::test_line_graph [32mPASSED[0m
test/transforms/test_linear_transformation.py::test_linear_transformation[matrix0] [32mPASSED[0m
test/transforms/test_linear_transformation.py::test_linear_transformation[matrix1] [32mPASSED[0m
test/transforms/test_local_cartesian.py::test_local_cartesian [32mPASSED[0m
test/transforms/test_local_degree_profile.py::test_target_indegree [32mPASSED[0m
test/transforms/test_mask_transform.py::test_index_to_mask [32mPASSED[0m
test/transforms/test_mask_transform.py::test_mask_to_index [32mPASSED[0m
test/transforms/test_mask_transform.py::test_hetero_index_to_mask [32mPASSED[0m
test/transforms/test_mask_transform.py::test_hetero_mask_to_index [32mPASSED[0m
test/transforms/test_node_property_split.py::test_node_property_split[popularity] [33mSKIPPED[0m
test/transforms/test_node_property_split.py::test_node_property_split[locality] [33mSKIPPED[0m
test/transforms/test_node_property_split.py::test_node_property_split[density] [33mSKIPPED[0m
test/transforms/test_normalize_features.py::test_normalize_scale [32mPASSED[0m
test/transforms/test_normalize_features.py::test_hetero_normalize_scale [32mPASSED[0m
test/transforms/test_normalize_rotation.py::test_normalize_rotation [32mPASSED[0m
test/transforms/test_normalize_scale.py::test_normalize_scale [32mPASSED[0m
test/transforms/test_one_hot_degree.py::test_one_hot_degree [32mPASSED[0m
test/transforms/test_pad.py::test_pad_repr [32mPASSED[0m
test/transforms/test_pad.py::test_pad_auto_edges[True-32-data0] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_auto_edges[True-32-data1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_auto_edges[True-64-data0] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_auto_edges[True-64-data1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_auto_edges[False-32-data0] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_auto_edges[False-32-data1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_auto_edges[False-64-data0] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_auto_edges[False-64-data1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_explicit_edges[True-300-32] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_explicit_edges[True-300-64] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_explicit_edges[True-411-32] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_explicit_edges[True-411-64] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_explicit_edges[False-300-32] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_explicit_edges[False-300-64] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_explicit_edges[False-411-32] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_explicit_edges[False-411-64] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_explicit_edges[True-300-32] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_explicit_edges[True-300-num_nodes1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_explicit_edges[True-num_edges1-32] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_explicit_edges[True-num_edges1-num_nodes1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_explicit_edges[False-300-32] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_explicit_edges[False-300-num_nodes1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_explicit_edges[False-num_edges1-32] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_explicit_edges[False-num_edges1-num_nodes1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_pad_values[11-10] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_pad_values[11-node_pad_value1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_pad_values[edge_pad_value1-10] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_pad_values[edge_pad_value1-node_pad_value1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_pad_values[edge_pad_value0-node_pad_value0] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_pad_values[edge_pad_value0-node_pad_value1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_pad_values[edge_pad_value0-node_pad_value2] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_pad_values[edge_pad_value1-node_pad_value0] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_pad_values[edge_pad_value1-node_pad_value1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_heterodata_pad_values[edge_pad_value1-node_pad_value2] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_exclude_keys[exclude_keys0-True-data0] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_exclude_keys[exclude_keys0-True-data1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_exclude_keys[exclude_keys0-False-data0] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_exclude_keys[exclude_keys0-False-data1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_exclude_keys[exclude_keys1-True-data0] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_exclude_keys[exclude_keys1-True-data1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_exclude_keys[exclude_keys1-False-data0] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_exclude_keys[exclude_keys1-False-data1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_exclude_keys[exclude_keys2-True-data0] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_exclude_keys[exclude_keys2-True-data1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_exclude_keys[exclude_keys2-False-data0] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_exclude_keys[exclude_keys2-False-data1] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_invalid_max_num_nodes[False] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_invalid_max_num_nodes[True] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_invalid_max_num_edges[False] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_invalid_max_num_edges[True] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_num_nodes_not_complete [32mPASSED[0m
test/transforms/test_pad.py::test_pad_invalid_padding_type [32mPASSED[0m
test/transforms/test_pad.py::test_pad_data_non_tensor_attr [32mPASSED[0m
test/transforms/test_pad.py::test_pad_node_additional_attr_mask[True] [32mPASSED[0m
test/transforms/test_pad.py::test_pad_node_additional_attr_mask[False] [32mPASSED[0m
test/transforms/test_pad.py::test_uniform_padding [32mPASSED[0m
test/transforms/test_pad.py::test_attr_name_padding [32mPASSED[0m
test/transforms/test_pad.py::test_attr_name_padding_invalid [32mPASSED[0m
test/transforms/test_pad.py::test_node_edge_type_padding[node] [32mPASSED[0m
test/transforms/test_pad.py::test_node_edge_type_padding[edge] [32mPASSED[0m
test/transforms/test_pad.py::test_edge_padding_invalid [32mPASSED[0m
test/transforms/test_point_pair_features.py::test_point_pair_features [32mPASSED[0m
test/transforms/test_polar.py::test_polar [32mPASSED[0m
test/transforms/test_radius_graph.py::test_radius_graph [33mSKIPPED[0m (Package
torch_cluster not found)
test/transforms/test_random_flip.py::test_random_flip [32mPASSED[0m
test/transforms/test_random_jitter.py::test_random_jitter [32mPASSED[0m
test/transforms/test_random_link_split.py::test_random_link_split [32mPASSED[0m
test/transforms/test_random_link_split.py::test_random_link_split_with_to_sparse_tensor [32mPASSED[0m
test/transforms/test_random_link_split.py::test_random_link_split_with_label [32mPASSED[0m
test/transforms/test_random_link_split.py::test_random_link_split_increment_label [32mPASSED[0m
test/transforms/test_random_link_split.py::test_random_link_split_on_hetero_data [32mPASSED[0m
test/transforms/test_random_link_split.py::test_random_link_split_on_undirected_hetero_data [32mPASSED[0m
test/transforms/test_random_link_split.py::test_random_link_split_insufficient_negative_edges [32mPASSED[0m
test/transforms/test_random_link_split.py::test_random_link_split_non_contiguous [32mPASSED[0m
test/transforms/test_random_link_split.py::test_random_link_split_on_dataset [33mSKIPPED[0m
test/transforms/test_random_node_split.py::test_random_node_split[1] [32mPASSED[0m
test/transforms/test_random_node_split.py::test_random_node_split[2] [32mPASSED[0m
test/transforms/test_random_node_split.py::test_random_node_split_on_hetero_data [32mPASSED[0m
test/transforms/test_random_rotate.py::test_random_rotate [32mPASSED[0m
test/transforms/test_random_scale.py::test_random_scale [32mPASSED[0m
test/transforms/test_random_shear.py::test_random_shear [32mPASSED[0m
test/transforms/test_remove_duplicated_edges.py::test_remove_duplicated_edges [32mPASSED[0m
test/transforms/test_remove_isolated_nodes.py::test_remove_isolated_nodes [32mPASSED[0m
test/transforms/test_remove_isolated_nodes.py::test_remove_isolated_nodes_in_hetero_data [32mPASSED[0m
test/transforms/test_remove_self_loops.py::test_remove_self_loops [32mPASSED[0m
test/transforms/test_remove_self_loops.py::test_hetero_remove_self_loops [32mPASSED[0m
test/transforms/test_remove_training_classes.py::test_remove_training_classes [32mPASSED[0m
test/transforms/test_rooted_subgraph.py::test_rooted_ego_nets [32mPASSED[0m
test/transforms/test_rooted_subgraph.py::test_rooted_rw_subgraph [33mSKIPPED[0m
test/transforms/test_rooted_subgraph.py::test_rooted_subgraph_minibatch [32mPASSED[0m
test/transforms/test_sample_points.py::test_sample_points [32mPASSED[0m
test/transforms/test_sign.py::test_sign [32mPASSED[0m
test/transforms/test_spherical.py::test_spherical [32mPASSED[0m
test/transforms/test_svd_feature_reduction.py::test_svd_feature_reduction [32mPASSED[0m
test/transforms/test_target_indegree.py::test_target_indegree [32mPASSED[0m
test/transforms/test_to_dense.py::test_to_dense [32mPASSED[0m
test/transforms/test_to_device.py::test_to_device[cpu] [32mPASSED[0m
test/transforms/test_to_sparse_tensor.py::test_to_sparse_tensor_basic[None] [32mPASSED[0m
test/transforms/test_to_sparse_tensor.py::test_to_sparse_tensor_basic[layout1] [32mPASSED[0m
test/transforms/test_to_sparse_tensor.py::test_to_sparse_tensor_basic[layout2] [32mPASSED[0m
test/transforms/test_to_sparse_tensor.py::test_to_sparse_tensor_and_keep_edge_index [32mPASSED[0m
test/transforms/test_to_sparse_tensor.py::test_hetero_to_sparse_tensor[None] [32mPASSED[0m
test/transforms/test_to_sparse_tensor.py::test_hetero_to_sparse_tensor[layout1] [32mPASSED[0m
test/transforms/test_to_sparse_tensor.py::test_hetero_to_sparse_tensor[layout2] [32mPASSED[0m
test/transforms/test_to_sparse_tensor.py::test_to_sparse_tensor_num_nodes_equals_num_edges [32mPASSED[0m
test/transforms/test_to_superpixels.py::test_to_superpixels [33mSKIPPED[0m
test/transforms/test_to_undirected.py::test_to_undirected [32mPASSED[0m
test/transforms/test_to_undirected.py::test_to_undirected_with_duplicates [32mPASSED[0m
test/transforms/test_to_undirected.py::test_hetero_to_undirected [32mPASSED[0m
test/transforms/test_two_hop.py::test_two_hop [32mPASSED[0m
test/transforms/test_virtual_node.py::test_virtual_node [32mPASSED[0m
test/utils/test_assortativity.py::test_assortativity [32mPASSED[0m
test/utils/test_augmentation.py::test_shuffle_node [32mPASSED[0m
test/utils/test_augmentation.py::test_mask_feature [32mPASSED[0m
test/utils/test_augmentation.py::test_add_random_edge [32mPASSED[0m
test/utils/test_coalesce.py::test_coalesce [32mPASSED[0m
test/utils/test_coalesce.py::test_coalesce_without_duplicates [32mPASSED[0m
test/utils/test_coalesce.py::test_coalesce_jit [32mPASSED[0m
test/utils/test_convert.py::test_to_scipy_sparse_matrix [33mSKIPPED[0m (Package
scipy not found)
test/utils/test_convert.py::test_from_scipy_sparse_matrix [33mSKIPPED[0m
test/utils/test_convert.py::test_to_networkx [32mPASSED[0m
test/utils/test_convert.py::test_from_networkx_set_node_attributes [32mPASSED[0m
test/utils/test_convert.py::test_to_networkx_undirected [32mPASSED[0m
test/utils/test_convert.py::test_to_networkx_undirected_options [32mPASSED[0m
test/utils/test_convert.py::test_to_networkx_hetero [32mPASSED[0m
test/utils/test_convert.py::test_from_networkx [32mPASSED[0m
test/utils/test_convert.py::test_from_networkx_group_attrs [32mPASSED[0m
test/utils/test_convert.py::test_networkx_vice_versa_convert [32mPASSED[0m
test/utils/test_convert.py::test_from_networkx_non_consecutive [32mPASSED[0m
test/utils/test_convert.py::test_from_networkx_inverse [32mPASSED[0m
test/utils/test_convert.py::test_from_networkx_non_numeric_labels [32mPASSED[0m
test/utils/test_convert.py::test_from_networkx_without_edges [32mPASSED[0m
test/utils/test_convert.py::test_from_networkx_with_same_node_and_edge_attributes [32mPASSED[0m
test/utils/test_convert.py::test_from_networkx_subgraph_convert [32mPASSED[0m
test/utils/test_convert.py::test_from_networkx_sbm[0.2-0.8-100] [32mPASSED[0m
test/utils/test_convert.py::test_to_networkit_vice_versa [33mSKIPPED[0m
test/utils/test_convert.py::test_to_networkit[None-None-True] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_networkit[None-None-False] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_networkit[None-3-True] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_networkit[None-3-False] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_networkit[edge_weight1-None-True] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_networkit[edge_weight1-None-False] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_networkit[edge_weight1-3-True] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_networkit[edge_weight1-3-False] [33mSKIPPED[0m
test/utils/test_convert.py::test_from_networkit[True-True] [33mSKIPPED[0m
test/utils/test_convert.py::test_from_networkit[True-False] [33mSKIPPED[0m
test/utils/test_convert.py::test_from_networkit[False-True] [33mSKIPPED[0m
test/utils/test_convert.py::test_from_networkit[False-False] [33mSKIPPED[0m
test/utils/test_convert.py::test_trimesh_vice_versa [33mSKIPPED[0m (Package
trimesh not found)
test/utils/test_convert.py::test_to_trimesh [33mSKIPPED[0m (Package trimesh not
found)
test/utils/test_convert.py::test_from_trimesh [33mSKIPPED[0m (Package trimesh
not found)
test/utils/test_convert.py::test_to_cugraph[True-True-None] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_cugraph[True-True-edge_weight1] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_cugraph[True-False-None] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_cugraph[True-False-edge_weight1] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_cugraph[False-True-None] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_cugraph[False-True-edge_weight1] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_cugraph[False-False-None] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_cugraph[False-False-edge_weight1] [33mSKIPPED[0m
test/utils/test_convert.py::test_from_cugraph[True-True-None] [33mSKIPPED[0m
test/utils/test_convert.py::test_from_cugraph[True-True-edge_weight1] [33mSKIPPED[0m
test/utils/test_convert.py::test_from_cugraph[True-False-None] [33mSKIPPED[0m
test/utils/test_convert.py::test_from_cugraph[True-False-edge_weight1] [33mSKIPPED[0m
test/utils/test_convert.py::test_from_cugraph[False-True-None] [33mSKIPPED[0m
test/utils/test_convert.py::test_from_cugraph[False-True-edge_weight1] [33mSKIPPED[0m
test/utils/test_convert.py::test_from_cugraph[False-False-None] [33mSKIPPED[0m
test/utils/test_convert.py::test_from_cugraph[False-False-edge_weight1] [33mSKIPPED[0m
test/utils/test_convert.py::test_to_dgl_graph [33mSKIPPED[0m (Package dgl not
found)
test/utils/test_convert.py::test_to_dgl_hetero_graph [33mSKIPPED[0m (Package
dgl not found)
test/utils/test_convert.py::test_to_dgl_sparse [33mSKIPPED[0m (Packages
{'torch_sparse', 'dgl'} not found)
test/utils/test_convert.py::test_from_dgl_graph [33mSKIPPED[0m (Package dgl not
found)
test/utils/test_convert.py::test_from_dgl_hetero_graph [33mSKIPPED[0m (Package
dgl not found)
test/utils/test_cross_entropy.py::test_sparse_cross_entropy_multiclass[False] [32mPASSED[0m
test/utils/test_cross_entropy.py::test_sparse_cross_entropy_multiclass[True] [32mPASSED[0m
test/utils/test_cross_entropy.py::test_sparse_cross_entropy_multilabel[False] [32mPASSED[0m
test/utils/test_cross_entropy.py::test_sparse_cross_entropy_multilabel[True] [32mPASSED[0m
test/utils/test_degree.py::test_degree [32mPASSED[0m
test/utils/test_dropout.py::test_dropout_adj [32mPASSED[0m
test/utils/test_dropout.py::test_dropout_node [32mPASSED[0m
test/utils/test_dropout.py::test_dropout_edge [32mPASSED[0m
test/utils/test_dropout.py::test_dropout_path [33mSKIPPED[0m (Package
torch_cluster not found)
test/utils/test_embedding.py::test_get_embeddings [32mPASSED[0m
test/utils/test_functions.py::test_cumsum [32mPASSED[0m
test/utils/test_geodesic.py::test_geodesic_distance [33mSKIPPED[0m (Package
gdist not found)
test/utils/test_grid.py::test_grid [32mPASSED[0m
test/utils/test_hetero.py::test_construct_bipartite_edge_index [32mPASSED[0m
test/utils/test_homophily.py::test_homophily [32mPASSED[0m
test/utils/test_index_sort.py::test_index_sort_stable[cpu] [32mPASSED[0m
test/utils/test_isolated.py::test_contains_isolated_nodes [32mPASSED[0m
test/utils/test_isolated.py::test_remove_isolated_nodes [32mPASSED[0m
test/utils/test_laplacian.py::test_get_laplacian [32mPASSED[0m
test/utils/test_lexsort.py::test_lexsort [32mPASSED[0m
test/utils/test_loop.py::test_contains_self_loops [32mPASSED[0m
test/utils/test_loop.py::test_remove_self_loops [32mPASSED[0m
test/utils/test_loop.py::test_segregate_self_loops [32mPASSED[0m
test/utils/test_loop.py::test_add_self_loops [32mPASSED[0m
test/utils/test_loop.py::test_add_self_loops_bipartite [32mPASSED[0m
test/utils/test_loop.py::test_add_remaining_self_loops [32mPASSED[0m
test/utils/test_loop.py::test_add_remaining_self_loops_without_initial_loops [32mPASSED[0m
test/utils/test_loop.py::test_get_self_loop_attr [32mPASSED[0m
test/utils/test_map.py::test_map_index[3-cpu] [33mSKIPPED[0m (Package pandas
not found)
test/utils/test_map.py::test_map_index[100000000-cpu] [33mSKIPPED[0m (Package
pandas not found)
test/utils/test_map.py::test_map_index_na[3-cpu] [33mSKIPPED[0m (Package pandas
not found)
test/utils/test_map.py::test_map_index_na[100000000-cpu] [33mSKIPPED[0m
test/utils/test_mask.py::test_mask_select [32mPASSED[0m
test/utils/test_mask.py::test_index_to_mask [32mPASSED[0m
test/utils/test_mask.py::test_mask_to_index [32mPASSED[0m
test/utils/test_mesh_laplacian.py::test_get_mesh_laplacian_of_cube [32mPASSED[0m
test/utils/test_mesh_laplacian.py::test_get_mesh_laplacian_of_irregular_triangular_prism [32mPASSED[0m
test/utils/test_negative_sampling.py::test_edge_index_to_vector_and_vice_versa [32mPASSED[0m
test/utils/test_negative_sampling.py::test_negative_sampling [32mPASSED[0m
test/utils/test_negative_sampling.py::test_bipartite_negative_sampling [32mPASSED[0m
test/utils/test_negative_sampling.py::test_batched_negative_sampling [32mPASSED[0m
test/utils/test_negative_sampling.py::test_bipartite_batched_negative_sampling [32mPASSED[0m
test/utils/test_negative_sampling.py::test_structured_negative_sampling [32mPASSED[0m
test/utils/test_negative_sampling.py::test_structured_negative_sampling_feasible [32mPASSED[0m
test/utils/test_nested.py::test_to_nested_tensor [32mPASSED[0m
test/utils/test_nested.py::test_from_nested_tensor [32mPASSED[0m
test/utils/test_nested.py::test_to_and_from_nested_tensor_autograd [32mPASSED[0m
test/utils/test_noise_scheduler.py::test_get_smld_sigma_schedule [32mPASSED[0m
test/utils/test_noise_scheduler.py::test_get_diffusion_beta_schedule[linear] [32mPASSED[0m
test/utils/test_noise_scheduler.py::test_get_diffusion_beta_schedule[quadratic] [32mPASSED[0m
test/utils/test_noise_scheduler.py::test_get_diffusion_beta_schedule[constant] [32mPASSED[0m
test/utils/test_noise_scheduler.py::test_get_diffusion_beta_schedule[sigmoid] [32mPASSED[0m
test/utils/test_normalize_edge_index.py::test_normalize_edge_index[False-False] [32mPASSED[0m
test/utils/test_normalize_edge_index.py::test_normalize_edge_index[False-True] [32mPASSED[0m
test/utils/test_normalize_edge_index.py::test_normalize_edge_index[True-False] [32mPASSED[0m
test/utils/test_normalize_edge_index.py::test_normalize_edge_index[True-True] [32mPASSED[0m
test/utils/test_normalized_cut.py::test_normalized_cut [32mPASSED[0m
test/utils/test_num_nodes.py::test_maybe_num_nodes [32mPASSED[0m
test/utils/test_num_nodes.py::test_maybe_num_nodes_dict [32mPASSED[0m
test/utils/test_one_hot.py::test_one_hot [32mPASSED[0m
test/utils/test_ppr.py::test_get_ppr[None] [33mSKIPPED[0m (Package numba not
found)
test/utils/test_ppr.py::test_get_ppr[target1] [33mSKIPPED[0m (Package numba not
found)
test/utils/test_random.py::test_erdos_renyi_graph [32mPASSED[0m
test/utils/test_random.py::test_stochastic_blockmodel_graph [32mPASSED[0m
test/utils/test_random.py::test_barabasi_albert_graph [32mPASSED[0m
test/utils/test_repeat.py::test_repeat [32mPASSED[0m
test/utils/test_scatter.py::test_scatter_validate [32mPASSED[0m
test/utils/test_scatter.py::test_scatter[sum-cpu] [33mSKIPPED[0m (Package
torch_scatter not found)
test/utils/test_scatter.py::test_scatter[add-cpu] [33mSKIPPED[0m (Package
torch_scatter not found)
test/utils/test_scatter.py::test_scatter[mean-cpu] [33mSKIPPED[0m (Package
torch_scatter not found)
test/utils/test_scatter.py::test_scatter[min-cpu] [33mSKIPPED[0m (Package
torch_scatter not found)
test/utils/test_scatter.py::test_scatter[max-cpu] [33mSKIPPED[0m (Package
torch_scatter not found)
test/utils/test_scatter.py::test_scatter_backward[sum-cpu] [32mPASSED[0m
test/utils/test_scatter.py::test_scatter_backward[add-cpu] [32mPASSED[0m
test/utils/test_scatter.py::test_scatter_backward[mean-cpu] [32mPASSED[0m
test/utils/test_scatter.py::test_scatter_backward[min-cpu] [32mPASSED[0m
test/utils/test_scatter.py::test_scatter_backward[max-cpu] [32mPASSED[0m
test/utils/test_scatter.py::test_scatter_any[cpu] [32mPASSED[0m
test/utils/test_scatter.py::test_group_argsort[False-4-cpu] [32mPASSED[0m
test/utils/test_scatter.py::test_group_argsort[True-4-cpu] [32mPASSED[0m
test/utils/test_scatter.py::test_scatter_argmax[cpu] [32mPASSED[0m
test/utils/test_scatter.py::test_group_cat[cpu] [32mPASSED[0m
test/utils/test_segment.py::test_segment[sum-enable_extensions-cpu] [32mPASSED[0m
test/utils/test_segment.py::test_segment[sum-disable_extensions-cpu] [32mPASSED[0m
test/utils/test_segment.py::test_segment[mean-enable_extensions-cpu] [32mPASSED[0m
test/utils/test_segment.py::test_segment[mean-disable_extensions-cpu] [32mPASSED[0m
test/utils/test_segment.py::test_segment[min-enable_extensions-cpu] [32mPASSED[0m
test/utils/test_segment.py::test_segment[min-disable_extensions-cpu] [32mPASSED[0m
test/utils/test_segment.py::test_segment[max-enable_extensions-cpu] [32mPASSED[0m
test/utils/test_segment.py::test_segment[max-disable_extensions-cpu] [32mPASSED[0m
test/utils/test_select.py::test_select [32mPASSED[0m
test/utils/test_select.py::test_narrow [32mPASSED[0m
test/utils/test_smiles.py::test_from_to_smiles[F/C=C/F] [33mSKIPPED[0m (Package
rdkit not found)
test/utils/test_smiles.py::test_from_to_smiles[F/C=C\\F0] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_smiles[F/C=C\\F1] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_smiles[COc1cccc([C@@H]2Oc3ccc(OC)cc3/C(=N/OC[C@@H](C)[C@H](OCc3ccccc3)C(C)C)[C@@H]2O)c1] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_smiles[C/C(=C\\C(=O)c1ccc(C)o1)Nc1ccc2c(c1)OCO2] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_smiles[F[B-](F)(F)c1cnc2ccccc2c1] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_smiles[COC(=O)[C@@]1(Cc2ccccc2)[C@H]2C(=O)N(C)C(=O)[C@H]2[C@H]2CN=C(SC)N21] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_smiles[O=C(O)c1ccc(NS(=O)(=O)c2ccc3c(c2)C(=O)c2cc(S(=O)(=O)Nc4ccc(C(=O)O)cc4)ccc2-3)cc1] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_rdmol[F/C=C/F] [33mSKIPPED[0m (Package
rdkit not found)
test/utils/test_smiles.py::test_from_to_rdmol[F/C=C\\F0] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_rdmol[F/C=C\\F1] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_rdmol[COc1cccc([C@@H]2Oc3ccc(OC)cc3/C(=N/OC[C@@H](C)[C@H](OCc3ccccc3)C(C)C)[C@@H]2O)c1] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_rdmol[C/C(=C\\C(=O)c1ccc(C)o1)Nc1ccc2c(c1)OCO2] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_rdmol[F[B-](F)(F)c1cnc2ccccc2c1] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_rdmol[COC(=O)[C@@]1(Cc2ccccc2)[C@H]2C(=O)N(C)C(=O)[C@H]2[C@H]2CN=C(SC)N21] [33mSKIPPED[0m
test/utils/test_smiles.py::test_from_to_rdmol[O=C(O)c1ccc(NS(=O)(=O)c2ccc3c(c2)C(=O)c2cc(S(=O)(=O)Nc4ccc(C(=O)O)cc4)ccc2-3)cc1] [33mSKIPPED[0m
test/utils/test_softmax.py::test_softmax [32mPASSED[0m
test/utils/test_softmax.py::test_softmax_backward [32mPASSED[0m
test/utils/test_softmax.py::test_softmax_dim [32mPASSED[0m
test/utils/test_sort_edge_index.py::test_sort_edge_index [32mPASSED[0m
test/utils/test_sort_edge_index.py::test_sort_edge_index_jit [32mPASSED[0m
test/utils/test_sparse.py::test_dense_to_sparse [32mPASSED[0m
test/utils/test_sparse.py::test_dense_to_sparse_bipartite [32mPASSED[0m
test/utils/test_sparse.py::test_is_torch_sparse_tensor [32mPASSED[0m
test/utils/test_sparse.py::test_is_sparse [32mPASSED[0m
test/utils/test_sparse.py::test_to_torch_coo_tensor [32mPASSED[0m
test/utils/test_sparse.py::test_to_torch_csr_tensor [32mPASSED[0m
test/utils/test_sparse.py::test_to_torch_csc_tensor [32mPASSED[0m
test/utils/test_sparse.py::test_to_torch_coo_tensor_save_load [32mPASSED[0m
test/utils/test_sparse.py::test_to_edge_index [32mPASSED[0m
test/utils/test_sparse.py::test_cat[0-layout0-cpu] [32mPASSED[0m
test/utils/test_sparse.py::test_cat[0-layout1-cpu] [32mPASSED[0m
test/utils/test_sparse.py::test_cat[0-layout2-cpu] [32mPASSED[0m
test/utils/test_sparse.py::test_cat[1-layout0-cpu] [32mPASSED[0m
test/utils/test_sparse.py::test_cat[1-layout1-cpu] [32mPASSED[0m
test/utils/test_sparse.py::test_cat[1-layout2-cpu] [32mPASSED[0m
test/utils/test_sparse.py::test_cat[dim2-layout0-cpu] [32mPASSED[0m
test/utils/test_sparse.py::test_cat[dim2-layout1-cpu] [32mPASSED[0m
test/utils/test_sparse.py::test_cat[dim2-layout2-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_basic[sum-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_basic[mean-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_reduce[min-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_reduce[max-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_layout[sum-layout0-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_layout[sum-layout1-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_layout[sum-layout2-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_layout[mean-layout0-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_layout[mean-layout1-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_layout[mean-layout2-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_layout[min-layout0-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_layout[min-layout1-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_layout[min-layout2-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_layout[max-layout0-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_layout[max-layout1-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_layout[max-layout2-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_jit[sum] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_jit[mean] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_edge_index[sum-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_edge_index[mean-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_edge_index[min-cpu] [32mPASSED[0m
test/utils/test_spmm.py::test_spmm_edge_index[max-cpu] [32mPASSED[0m
test/utils/test_subgraph.py::test_get_num_hops [32mPASSED[0m
test/utils/test_subgraph.py::test_subgraph [32mPASSED[0m
test/utils/test_subgraph.py::test_subgraph_large_index[cpu] [33mSKIPPED[0m
test/utils/test_subgraph.py::test_bipartite_subgraph [32mPASSED[0m
test/utils/test_subgraph.py::test_bipartite_subgraph_large_index[cpu] [33mSKIPPED[0m
test/utils/test_subgraph.py::test_k_hop_subgraph [32mPASSED[0m
test/utils/test_to_dense_adj.py::test_to_dense_adj [32mPASSED[0m
test/utils/test_to_dense_adj.py::test_to_dense_adj_with_empty_edge_index [32mPASSED[0m
test/utils/test_to_dense_adj.py::test_to_dense_adj_with_duplicate_entries [32mPASSED[0m
test/utils/test_to_dense_batch.py::test_to_dense_batch[70.0] [32mPASSED[0m
test/utils/test_to_dense_batch.py::test_to_dense_batch[fill1] [32mPASSED[0m
test/utils/test_to_dense_batch.py::test_to_dense_batch_disable_dynamic_shapes [32mPASSED[0m
test/utils/test_to_dense_batch.py::test_to_dense_batch_jit [33mSKIPPED[0m (Fast
test run)
test/utils/test_train_test_split_edges.py::test_train_test_split_edges [32mPASSED[0m
test/utils/test_tree_decomposition.py::test_tree_decomposition[F/C=C/F] [33mSKIPPED[0m
test/utils/test_tree_decomposition.py::test_tree_decomposition[C/C(=C\\C(=O)c1ccc(C)o1)Nc1ccc2c(c1)OCO2] [33mSKIPPED[0m
test/utils/test_trim_to_layer.py::test_trim_sparse_tensor [33mSKIPPED[0m
test/utils/test_trim_to_layer.py::test_trim_to_layer_basic [32mPASSED[0m
test/utils/test_trim_to_layer.py::test_trim_to_layer_hetero [32mPASSED[0m
test/utils/test_trim_to_layer.py::test_trim_to_layer_with_neighbor_loader [33mSKIPPED[0m
test/utils/test_unbatch.py::test_unbatch [32mPASSED[0m
test/utils/test_unbatch.py::test_unbatch_edge_index [32mPASSED[0m
test/utils/test_undirected.py::test_is_undirected [32mPASSED[0m
test/utils/test_undirected.py::test_to_undirected [32mPASSED[0m
test/visualization/test_graph_visualization.py::test_visualize_graph_via_graphviz[None] [33mSKIPPED[0m
test/visualization/test_graph_visualization.py::test_visualize_graph_via_graphviz[graphviz] [33mSKIPPED[0m
test/visualization/test_graph_visualization.py::test_visualize_graph_via_graphviz_with_node_labels[None] [33mSKIPPED[0m
test/visualization/test_graph_visualization.py::test_visualize_graph_via_graphviz_with_node_labels[graphviz] [33mSKIPPED[0m
test/visualization/test_graph_visualization.py::test_visualize_graph_via_networkx[None] [33mSKIPPED[0m
test/visualization/test_graph_visualization.py::test_visualize_graph_via_networkx[networkx] [33mSKIPPED[0m
test/visualization/test_influence.py::test_influence [32mPASSED[0m

=================================== FAILURES ===================================
[31m[1m_____________________________ test_set_clear_mask ______________________________[0m

hetero_data = HeteroData(
  paper={ x=[8, 16] },
  author={ x=[10, 8] },
  (paper, to, paper)={
    edge_index=[2, 10],
    edge_att...index=[2, 10],
    edge_attr=[10, 8],
  },
  (author, to, paper)={
    edge_index=[2, 10],
    edge_attr=[10, 8],
  }
)

    def test_set_clear_mask(hetero_data):
        edge_mask_dict = {
            ('paper', 'to', 'paper'): torch.ones(200),
            ('author', 'to', 'paper'): torch.ones(100),
            ('paper', 'to', 'author'): torch.ones(100),
        }
    
        model = HeteroModel()
    
        set_hetero_masks(model, edge_mask_dict, hetero_data.edge_index_dict)
        for edge_type in hetero_data.edge_types:
            # Check that masks are correctly set:
            assert torch.allclose(model.conv1.convs[edge_type]._edge_mask,
                                  edge_mask_dict[edge_type])
            assert model.conv1.convs[edge_type].explain
    
        clear_masks(model)
        for edge_type in hetero_data.edge_types:
            assert model.conv1.convs[edge_type]._edge_mask is None
            assert not model.conv1.convs[edge_type].explain
    
>       model = to_hetero(GraphSAGE(), hetero_data.metadata(), debug=False)

[1m[31mtest/explain/algorithm/test_explain_algorithm_utils.py[0m:65: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:119: in to_hetero
    transformer = ToHeteroTransformer(module, metadata, aggr, input_map, debug)
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:143: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffceea778f0>
root = GraphSAGE(
  (conv1): SAGEConv((-1, -1), 32, aggr=mean)
  (conv2): SAGEConv((-1, -1), 32, aggr=mean)
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m__________________________ test_sequential_to_hetero ___________________________[0m

    def test_sequential_to_hetero():
        model = Sequential('x, edge_index', [
            (SAGEConv((-1, -1), 32), 'x, edge_index -> x1'),
            ReLU(),
            (SAGEConv((-1, -1), 64), 'x1, edge_index -> x2'),
            ReLU(),
        ])
    
        x_dict = {
            'paper': torch.randn(100, 16),
            'author': torch.randn(100, 16),
        }
        edge_index_dict = {
            ('paper', 'cites', 'paper'):
            torch.randint(100, (2, 200), dtype=torch.long),
            ('paper', 'written_by', 'author'):
            torch.randint(100, (2, 200), dtype=torch.long),
            ('author', 'writes', 'paper'):
            torch.randint(100, (2, 200), dtype=torch.long),
        }
        metadata = list(x_dict.keys()), list(edge_index_dict.keys())
    
>       model = to_hetero(model, metadata, debug=False)

[1m[31mtest/nn/test_sequential.py[0m:171: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:119: in to_hetero
    transformer = ToHeteroTransformer(module, metadata, aggr, input_map, debug)
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:143: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcc95a06b0>
root = Sequential(
  (0) - SAGEConv((-1, -1), 32, aggr=mean): x, edge_index -> x1
  (1) - ReLU(): x1 -> x1
  (2) - SAGEConv((-1, -1), 64, aggr=mean): x1, edge_index -> x2
  (3) - ReLU(): x2 -> x2
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m______________________________ test_to_fixed_size ______________________________[0m

    def test_to_fixed_size():
        x = torch.randn(10, 16)
        batch = torch.zeros(10, dtype=torch.long)
    
        model = Model()
        assert model(x, batch).size() == (1, 16)
    
>       model = to_fixed_size(model, batch_size=10)

[1m[31mtest/nn/test_to_fixed_size_transformer.py[0m:23: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_fixed_size_transformer.py[0m:24: in to_fixed_size
    transformer = ToFixedSizeTransformer(module, batch_size, debug)
[1m[31mtorch_geometric/nn/to_fixed_size_transformer.py[0m:30: in __init__
    super().__init__(module, debug=debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcc94f1fd0>
root = Model(
  (aggr): SumAggregation()
), concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m_____________________________ test_to_hetero_basic _____________________________[0m

    def test_to_hetero_basic():
        x_dict = {
            'paper': torch.randn(100, 16),
            'author': torch.randn(100, 16),
        }
        edge_index_dict = {
            ('paper', 'cites', 'paper'):
            torch.randint(100, (2, 200), dtype=torch.long),
            ('paper', 'written_by', 'author'):
            torch.randint(100, (2, 200), dtype=torch.long),
            ('author', 'writes', 'paper'):
            torch.randint(100, (2, 200), dtype=torch.long),
        }
        edge_attr_dict = {
            ('paper', 'cites', 'paper'): torch.randn(200, 8),
            ('paper', 'written_by', 'author'): torch.randn(200, 8),
            ('author', 'writes', 'paper'): torch.randn(200, 8),
        }
    
        if torch_geometric.typing.WITH_TORCH_SPARSE:
            adj_t_dict = {}
            for edge_type, (row, col) in edge_index_dict.items():
                adj_t_dict[edge_type] = SparseTensor(
                    row=col,
                    col=row,
                    sparse_sizes=(100, 100),
                )
    
        metadata = list(x_dict.keys()), list(edge_index_dict.keys())
    
        model = Net1()
>       model = to_hetero(model, metadata, debug=False)

[1m[31mtest/nn/test_to_hetero_transformer.py[0m:210: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:119: in to_hetero
    transformer = ToHeteroTransformer(module, metadata, aggr, input_map, debug)
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:143: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcc94f39b0>
root = Net1(
  (lin1): Linear(in_features=16, out_features=32, bias=True)
  (lin2): Linear(in_features=8, out_features=16, bias=True)
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
        def collect_tensor_attrs(m: torch.nn.Module,
>                                prefix_atoms: st.List[str]):
[1m[31mE                                AttributeError: module 'torch.fx._symbolic_trace' has no attribute 'List'[0m

[1m[31mtorch_geometric/nn/fx.py[0m:314: AttributeError
[31m[1m___________________________ test_to_hetero_with_gcn ____________________________[0m

    def test_to_hetero_with_gcn():
        x_dict = {
            'paper': torch.randn(100, 16),
        }
        edge_index_dict = {
            ('paper', 'cites', 'paper'): torch.randint(100, (2, 200)),
            ('paper', 'rev_cites', 'paper'): torch.randint(100, (2, 200)),
        }
        metadata = list(x_dict.keys()), list(edge_index_dict.keys())
    
        model = GCN()
>       model = to_hetero(model, metadata, debug=False)

[1m[31mtest/nn/test_to_hetero_transformer.py[0m:334: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:119: in to_hetero
    transformer = ToHeteroTransformer(module, metadata, aggr, input_map, debug)
[1m[31mtorch_geometric/nn/to_hetero_transformer.py[0m:143: in __init__
    super().__init__(module, input_map, debug)
[1m[31mtorch_geometric/nn/fx.py[0m:74: in __init__
    self.gm = symbolic_trace(module)
[1m[31mtorch_geometric/nn/fx.py[0m:375: in symbolic_trace
    return GraphModule(module, Tracer().trace(module, concrete_args))
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <torch_geometric.nn.fx.symbolic_trace.<locals>.Tracer object at 0x7ffcd0357dd0>
root = GCN(
  (conv1): GCNConv(16, 32)
  (conv2): GCNConv(32, 64)
)
concrete_args = None

    @st.compatibility(is_backward_compatible=True)
    def trace(self, root: st.Union[torch.nn.Module, st.Callable[..., Any]],
              concrete_args: Optional[Dict[str, Any]] = None) -> Graph:
    
        if isinstance(root, torch.nn.Module):
            self.root = root
            fn = type(root).forward
            self.submodule_paths = {
                mod: name
                for name, mod in root.named_modules()
            }
        else:
            self.root = torch.nn.Module()
            fn = root
    
        tracer_cls: Optional[st.Type['Tracer']] = getattr(
            self, '__class__', None)
        self.graph = Graph(tracer_cls=tracer_cls)
    
        self.tensor_attrs: Dict[st.Union[torch.Tensor, st.ScriptObject],
                                str] = {}
    
```
