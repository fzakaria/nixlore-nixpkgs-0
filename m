From: "MelihDarcanxyz" <MelihDarcanxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-torch-geometric
Date: Wed, 03 Sep 2025 21:55:07 +0000
Message-ID: <439992.c3250934922@nixpkgs.nixlore.dev>
In-Reply-To: <439992@nixpkgs.nixlore.dev>
References: <439992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439992#issuecomment-3250934922
X-GitHub-Login: MelihDarcanxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ca0lic2vafw1x2gp8dh8cldkf0ls5pf5-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/torch_geometric/warnings.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
[1m[92mSuccessfully built [4mtorch_geometric-2.6.1-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torch_geometric-2.6.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed torch_geometric-2.6.1-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/13i0mwx68icg826gnf0vqvjp6lwzixq5-python3.12-torch-geometric-2.6.1
checking for references to /build/ in /nix/store/13i0mwx68icg826gnf0vqvjp6lwzixq5-python3.12-torch-geometric-2.6.1...
patching script interpreter paths in /nix/store/13i0mwx68icg826gnf0vqvjp6lwzixq5-python3.12-torch-geometric-2.6.1
stripping (with command strip and flags -S -p) in  /nix/store/13i0mwx68icg826gnf0vqvjp6lwzixq5-python3.12-torch-geometric-2.6.1/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/6byd2zwwg10s8d4byhapy0n36iadrvfk-python3.12-torch-geometric-2.6.1-dist
checking for references to /build/ in /nix/store/6byd2zwwg10s8d4byhapy0n36iadrvfk-python3.12-torch-geometric-2.6.1-dist...
patching script interpreter paths in /nix/store/6byd2zwwg10s8d4byhapy0n36iadrvfk-python3.12-torch-geometric-2.6.1-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: torch_geometric
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_asap\)\ and\ not\ \(test_graph_unet\)\ and\ not\ \(test_type_repr\)
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.12.11, pytest-8.3.5, pluggy-1.5.0 -- /nix/store/vxl8pzgkkw8vdb4agzwm58imrfclmfrx-python3-3.12.11/bin/python3.12
cachedir: .pytest_cache
hypothesis profile 'ci' -> database=None, deadline=None, print_blob=True, derandomize=True, suppress_health_check=[HealthCheck.too_slow]
rootdir: /build/source
configfile: pyproject.toml
plugins: hypothesis-6.130.12
[1mcollecting ... [0m[1m
collecting 92 items                                                            [0m[1m
collecting 151 items                                                           [0m[1m
collecting 286 items                                                           [0m[1m
collecting 2268 items                                                          [0m[1m
collecting 2419 items                                                          [0m[1m
collecting 3318 items                                                          [0m[1m
collecting 3520 items                                                          [0m[1m
collecting 5593 items                                                          [0m[1m
collecting 5983 items                                                          [0m[1m
collecting 6174 items                                                          [0m[1m
collecting 6361 items                                                          [0m[1m
collected 6455 items / 4 deselected / 6451 selected                            [0m

test/contrib/explain/test_pgm_explainer.py::test_pgm_explainer_classification[node-randint-2] [33mSKIPPED[0m
test/contrib/explain/test_pgm_explainer.py::test_pgm_explainer_classification[node-randint-6] [33mSKIPPED[0m
test/contrib/explain/test_pgm_explainer.py::test_pgm_explainer_classification[graph-mean-2] [33mSKIPPED[0m
test/contrib/explain/test_pgm_explainer.py::test_pgm_explainer_classification[graph-mean-6] [33mSKIPPED[0m
test/contrib/explain/test_pgm_explainer.py::test_pgm_explainer_classification[graph-max-2] [33mSKIPPED[0m
test/contrib/explain/test_pgm_explainer.py::test_pgm_explainer_classification[graph-max-6] [33mSKIPPED[0m
test/contrib/explain/test_pgm_explainer.py::test_pgm_explainer_classification[graph-min-2] [33mSKIPPED[0m
test/contrib/explain/test_pgm_explainer.py::test_pgm_explainer_classification[graph-min-6] [33mSKIPPED[0m
test/contrib/explain/test_pgm_explainer.py::test_pgm_explainer_classification[graph-zero-2] [33mSKIPPED[0m
test/contrib/explain/test_pgm_explainer.py::test_pgm_explainer_classification[graph-zero-6] [33mSKIPPED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-False-masked-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-False-masked-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-False-margin-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-False-margin-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-False-prob_margin-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-False-prob_margin-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-False-tanh_margin-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-False-tanh_margin-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-True-masked-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-True-masked-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-True-margin-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-True-margin-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-True-prob_margin-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-True-prob_margin-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-True-tanh_margin-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[False-True-tanh_margin-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-False-masked-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-False-masked-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-False-margin-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-False-margin-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-False-prob_margin-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-False-prob_margin-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-False-tanh_margin-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-False-tanh_margin-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-True-masked-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-True-masked-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-True-margin-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-True-margin-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-True-prob_margin-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-True-prob_margin-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-True-tanh_margin-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_prbcd_attack[True-True-tanh_margin-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_grbcd_attack[False-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_grbcd_attack[False-1-GNN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_grbcd_attack[True-1-GCN] [32mPASSED[0m
test/contrib/nn/models/test_rbcd_attack.py::test_grbcd_attack[True-1-GNN] [32mPASSED[0m
test/data/lightning/test_datamodule.py::test_lightning_dataset[None] [33mSKIPPED[0md)
test/data/lightning/test_datamodule.py::test_lightning_dataset[ddp] [33mSKIPPED[0md)
test/data/lightning/test_datamodule.py::test_lightning_node_data[None-full] [33mSKIPPED[0m not found)
test/data/lightning/test_datamodule.py::test_lightning_node_data[None-neighbor] [33mSKIPPED[0m not found)
test/data/lightning/test_datamodule.py::test_lightning_node_data[ddp-full] [33mSKIPPED[0m not found)
test/data/lightning/test_datamodule.py::test_lightning_node_data[ddp-neighbor] [33mSKIPPED[0m not found)
test/data/lightning/test_datamodule.py::test_lightning_hetero_node_data [33mSKIPPED[0md)
test/data/lightning/test_datamodule.py::test_lightning_data_custom_sampler [33mSKIPPED[0m
test/data/lightning/test_datamodule.py::test_lightning_hetero_link_data [33mSKIPPED[0m
test/data/lightning/test_datamodule.py::test_lightning_hetero_link_data_custom_store [33mSKIPPED[0m
test/data/lightning/test_datamodule.py::test_eval_loader_kwargs [33mSKIPPED[0m
test/data/test_batch.py::test_batch_basic [32mPASSED[0m
test/data/test_batch.py::test_index [32mPASSED[0m
test/data/test_batch.py::test_edge_index [32mPASSED[0m
test/data/test_batch.py::test_batch_with_sparse_tensor [33mSKIPPED[0m (Package
torch_sparse not found)
test/data/test_batch.py::test_batch_with_torch_coo_tensor [32mPASSED[0m
test/data/test_batch.py::test_batching_with_new_dimension [32mPASSED[0m
test/data/test_batch.py::test_pickling [32mPASSED[0m
test/data/test_batch.py::test_recursive_batch [32mPASSED[0m
test/data/test_batch.py::test_batching_of_batches [32mPASSED[0m
test/data/test_batch.py::test_hetero_batch [32mPASSED[0m
test/data/test_batch.py::test_pair_data_batching [32mPASSED[0m
test/data/test_batch.py::test_batch_with_empty_list [32mPASSED[0m
test/data/test_batch.py::test_nested_follow_batch [32mPASSED[0m
test/data/test_batch.py::test_torch_sparse_batch[layout0] [32mPASSED[0m
test/data/test_batch.py::test_torch_sparse_batch[layout1] [32mPASSED[0m
test/data/test_batch.py::test_torch_sparse_batch[layout2] [32mPASSED[0m
test/data/test_batch.py::test_torch_nested_batch [32mPASSED[0m
test/data/test_data.py::test_data [32mPASSED[0m
test/data/test_data.py::test_data_attr_cache [32mPASSED[0m
test/data/test_data.py::test_data_attr_cache_not_shared [32mPASSED[0m
test/data/test_data.py::test_to_heterogeneous_empty_edge_index [32mPASSED[0m
test/data/test_data.py::test_data_subgraph [32mPASSED[0m
test/data/test_data.py::test_data_subgraph_with_list_field [32mPASSED[0m
test/data/test_data.py::test_data_empty_subgraph [32mPASSED[0m
test/data/test_data.py::test_copy_data [32mPASSED[0m
test/data/test_data.py::test_data_sort [32mPASSED[0m
test/data/test_data.py::test_debug_data [32mPASSED[0m
test/data/test_data.py::test_data_share_memory [32mPASSED[0m
test/data/test_data.py::test_data_setter_properties [32mPASSED[0m
test/data/test_data.py::test_data_update [32mPASSED[0m
test/data/test_data.py::test_basic_feature_store [32mPASSED[0m
test/data/test_data.py::test_basic_graph_store [33mSKIPPED[0m (Package
torch_sparse not found)
test/data/test_data.py::test_data_generate_ids [32mPASSED[0m
test/data/test_data.py::test_data_with_tensor_frame [33mSKIPPED[0m (Package
torch_frame not found)
test/data/test_data.py::test_data_time_handling[8-4] [32mPASSED[0m
test/data/test_database.py::test_database_single_tensor[None-SQLiteDatabase] [32mPASSED[0m
test/data/test_database.py::test_database_single_tensor[1-SQLiteDatabase] [32mPASSED[0m
test/data/test_database.py::test_database_schema[SQLiteDatabase] [32mPASSED[0m
test/data/test_database.py::test_index[SQLiteDatabase] [32mPASSED[0m
test/data/test_database.py::test_edge_index[SQLiteDatabase] [32mPASSED[0m
test/data/test_database.py::test_database_syntactic_sugar [32mPASSED[0m
test/data/test_datapipes.py::test_dataset_adapter [32mPASSED[0m
test/data/test_datapipes.py::test_datapipe_batch_graphs [32mPASSED[0m
test/data/test_datapipes.py::test_functional_transform [32mPASSED[0m
test/data/test_datapipes.py::test_datapipe_parse_smiles [33mSKIPPED[0m (Package
rdkit not found)
test/data/test_dataset.py::test_in_memory_dataset [32mPASSED[0m
test/data/test_dataset.py::test_stored_in_memory_dataset [32mPASSED[0m
test/data/test_dataset.py::test_stored_hetero_in_memory_dataset [32mPASSED[0m
test/data/test_dataset.py::test_index [32mPASSED[0m
test/data/test_dataset.py::test_edge_index [32mPASSED[0m
test/data/test_dataset.py::test_in_memory_num_classes [32mPASSED[0m
test/data/test_dataset.py::test_in_memory_dataset_copy [32mPASSED[0m
test/data/test_dataset.py::test_to_datapipe [32mPASSED[0m
test/data/test_dataset.py::test_in_memory_sparse_tensor_dataset [33mSKIPPED[0m
test/data/test_dataset.py::test_collate_with_new_dimension [32mPASSED[0m
test/data/test_dataset.py::test_hetero_in_memory_dataset [32mPASSED[0m
test/data/test_dataset.py::test_override_behavior [32mPASSED[0m
test/data/test_dataset.py::test_lists_of_tensors_in_memory_dataset [32mPASSED[0m
test/data/test_dataset.py::test_lists_of_sparse_tensors [33mSKIPPED[0m (Package
torch_sparse not found)
test/data/test_dataset.py::test_file_names_as_property_and_method [32mPASSED[0m
test/data/test_dataset.py::test_to_on_disk_dataset [32mPASSED[0m
test/data/test_dataset_summary.py::test_dataset_summary [32mPASSED[0m
test/data/test_dataset_summary.py::test_dataset_summary_representation [33mSKIPPED[0m
test/data/test_dataset_summary.py::test_dataset_summary_hetero [33mSKIPPED[0m
test/data/test_dataset_summary.py::test_dataset_summary_hetero_representation_length [33mSKIPPED[0m
test/data/test_dataset_summary.py::test_dataset_summary_hetero_per_type_check [32mPASSED[0m
test/data/test_feature_store.py::test_feature_store [32mPASSED[0m
test/data/test_feature_store.py::test_feature_store_override [32mPASSED[0m
test/data/test_graph_store.py::test_graph_store [32mPASSED[0m
test/data/test_graph_store.py::test_graph_store_conversion [32mPASSED[0m
test/data/test_hetero_data.py::test_init_hetero_data [32mPASSED[0m
test/data/test_hetero_data.py::test_hetero_data_to_from_dict [32mPASSED[0m
test/data/test_hetero_data.py::test_hetero_data_functions [32mPASSED[0m
test/data/test_hetero_data.py::test_hetero_data_set_value_dict [32mPASSED[0m
test/data/test_hetero_data.py::test_hetero_data_rename [32mPASSED[0m
test/data/test_hetero_data.py::test_dangling_types [32mPASSED[0m
test/data/test_hetero_data.py::test_hetero_data_subgraph [32mPASSED[0m
test/data/test_hetero_data.py::test_hetero_data_empty_subgraph [32mPASSED[0m
test/data/test_hetero_data.py::test_copy_hetero_data [32mPASSED[0m
test/data/test_hetero_data.py::test_to_homogeneous_and_vice_versa [32mPASSED[0m
test/data/test_hetero_data.py::test_to_homogeneous_padding [32mPASSED[0m
test/data/test_hetero_data.py::test_hetero_data_to_canonical [32mPASSED[0m
test/data/test_hetero_data.py::test_hetero_data_invalid_names [32mPASSED[0m
test/data/test_hetero_data.py::test_hetero_data_update [32mPASSED[0m
test/data/test_hetero_data.py::test_basic_feature_store [32mPASSED[0m
test/data/test_hetero_data.py::test_hetero_data_with_tensor_frame [33mSKIPPED[0m
test/data/test_hetero_data.py::test_basic_graph_store [33mSKIPPED[0m (Package
torch_sparse not found)
test/data/test_hetero_data.py::test_generate_ids [32mPASSED[0m
test/data/test_hetero_data.py::test_invalid_keys [32mPASSED[0m
test/data/test_hypergraph_data.py::test_hypergraph_data [32mPASSED[0m
test/data/test_hypergraph_data.py::test_hypergraphdata_subgraph [32mPASSED[0m
test/data/test_inherit.py::test_inherit [32mPASSED[0m
test/data/test_on_disk_dataset.py::test_pickle [32mPASSED[0m
test/data/test_on_disk_dataset.py::test_custom_schema [32mPASSED[0m
test/data/test_remote_backend_utils.py::test_num_nodes_size[MyGraphStore-MyFeatureStore] [32mPASSED[0m
test/data/test_remote_backend_utils.py::test_num_nodes_size[MyGraphStore-HeteroData] [32mPASSED[0m
test/data/test_remote_backend_utils.py::test_num_nodes_size[HeteroData-MyFeatureStore] [32mPASSED[0m
test/data/test_remote_backend_utils.py::test_num_nodes_size[HeteroData-HeteroData] [32mPASSED[0m
test/data/test_storage.py::test_base_storage [32mPASSED[0m
test/data/test_storage.py::test_storage_tensor_methods [32mPASSED[0m
test/data/test_storage.py::test_setter_and_getter [32mPASSED[0m
test/data/test_temporal.py::test_temporal_data [32mPASSED[0m
test/data/test_temporal.py::test_train_val_test_split [32mPASSED[0m
test/data/test_temporal.py::test_temporal_indexing [32mPASSED[0m
test/data/test_view.py::test_views [32mPASSED[0m
test/datasets/graph_generator/test_ba_graph.py::test_ba_graph [32mPASSED[0m
test/datasets/graph_generator/test_er_graph.py::test_er_graph [32mPASSED[0m
test/datasets/graph_generator/test_grid_graph.py::test_grid_graph [32mPASSED[0m
test/datasets/graph_generator/test_tree_graph.py::test_tree_graph[False] [32mPASSED[0m
test/datasets/graph_generator/test_tree_graph.py::test_tree_graph[True] [32mPASSED[0m
test/datasets/motif_generator/test_custom_motif.py::test_custom_motif_pyg_data [32mPASSED[0m
test/datasets/motif_generator/test_custom_motif.py::test_custom_motif_networkx [32mPASSED[0m
test/datasets/motif_generator/test_custom_motif.py::test_custom_motif_unknown [32mPASSED[0m
test/datasets/motif_generator/test_cycle_motif.py::test_cycle_motif [32mPASSED[0m
test/datasets/motif_generator/test_grid_motif.py::test_grid_motif [32mPASSED[0m
test/datasets/motif_generator/test_house_motif.py::test_house_motif [32mPASSED[0m
test/datasets/test_ba_shapes.py::test_ba_shapes [32mPASSED[0m
test/datasets/test_bzr.py::test_bzr [33mSKIPPED[0m (Fast test run)
test/datasets/test_bzr.py::test_bzr_with_node_attr [33mSKIPPED[0m (Fast test
run)
test/datasets/test_elliptic.py::test_elliptic_bitcoin_dataset [33mSKIPPED[0m
test/datasets/test_enzymes.py::test_enzymes [33mSKIPPED[0m (No internet
connection)
test/datasets/test_enzymes.py::test_enzymes_with_node_attr [33mSKIPPED[0m (No
internet connection)
test/datasets/test_enzymes.py::test_cleaned_enzymes [33mSKIPPED[0m (No internet
connection)
test/datasets/test_explainer_dataset.py::test_explainer_dataset_ba_house[HouseMotif-BAGraph] [32mPASSED[0m
test/datasets/test_explainer_dataset.py::test_explainer_dataset_ba_house[house-BAGraph] [32mPASSED[0m
test/datasets/test_explainer_dataset.py::test_explainer_dataset_reproducibility [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[node-0-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[node-0-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[node-1-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[node-1-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[node-4-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[node-4-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[graph-0-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[graph-0-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[graph-1-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[graph-1-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[graph-4-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[graph-4-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[auto-0-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[auto-0-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[auto-1-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[auto-1-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[auto-4-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_dataset[auto-4-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[node-0-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[node-0-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[node-1-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[node-1-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[node-4-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[node-4-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[graph-0-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[graph-0-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[graph-1-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[graph-1-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[graph-4-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[graph-4-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[auto-0-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[auto-0-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[auto-1-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[auto-1-10] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[auto-4-1] [32mPASSED[0m
test/datasets/test_fake.py::test_fake_hetero_dataset[auto-4-10] [32mPASSED[0m
test/datasets/test_imdb_binary.py::test_imdb_binary [33mSKIPPED[0m (Fast test
run)
test/datasets/test_infection_dataset.py::test_infection_dataset [32mPASSED[0m
test/datasets/test_infection_dataset.py::test_infection_dataset_reproducibility [32mPASSED[0m
test/datasets/test_karate.py::test_karate [32mPASSED[0m
test/datasets/test_mutag.py::test_mutag [33mSKIPPED[0m (No internet connection)
test/datasets/test_mutag.py::test_mutag_with_node_attr [33mSKIPPED[0m (No
internet connection)
test/datasets/test_planetoid.py::test_citeseer [33mSKIPPED[0m (Package scipy
not found)
test/datasets/test_planetoid.py::test_citeseer_with_full_split [33mSKIPPED[0m
test/datasets/test_planetoid.py::test_citeseer_with_random_split [33mSKIPPED[0m
test/datasets/test_snap_dataset.py::test_ego_facebook_snap_dataset [33mSKIPPED[0m
test/datasets/test_snap_dataset.py::test_soc_slashdot_snap_dataset [33mSKIPPED[0m
test/datasets/test_snap_dataset.py::test_wiki_vote_snap_dataset [33mSKIPPED[0m
test/datasets/test_suite_sparse.py::test_suite_sparse_dataset [33mSKIPPED[0m
test/datasets/test_suite_sparse.py::test_illc1850_suite_sparse_dataset [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_loader.py::test_dist_link_neighbor_loader_homo[None-True-0-2] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_loader.py::test_dist_link_neighbor_loader_hetero[edge_type0-None-True-0-2] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler[False] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler[True] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_temporal[uniform-None] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_temporal[uniform-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_temporal[last-None] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_temporal[last-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_edge_level_temporal[uniform-seed_time0] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_edge_level_temporal[uniform-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_edge_level_temporal[last-seed_time0] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_edge_level_temporal[last-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_hetero[False] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_hetero[True] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_temporal_hetero[uniform-None] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_temporal_hetero[uniform-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_temporal_hetero[uniform-seed_time2] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_temporal_hetero[last-None] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_temporal_hetero[last-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_temporal_hetero[last-seed_time2] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_edge_level_temporal_hetero[uniform-seed_time0] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_edge_level_temporal_hetero[uniform-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_edge_level_temporal_hetero[last-seed_time0] [33mSKIPPED[0m
test/distributed/test_dist_link_neighbor_sampler.py::test_dist_link_neighbor_sampler_edge_level_temporal_hetero[last-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_loader.py::test_dist_neighbor_loader_homo[True-0-2] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_loader.py::test_dist_neighbor_loader_hetero[True-0-2] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler[False] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler[True] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_temporal[uniform-None] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_temporal[uniform-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_edge_level_temporal[last-seed_time0] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_hetero[False] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_hetero[True] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_temporal_hetero[uniform-None] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_temporal_hetero[uniform-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_temporal_hetero[uniform-seed_time2] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_temporal_hetero[last-None] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_temporal_hetero[last-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_temporal_hetero[last-seed_time2] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_edge_level_temporal_hetero[uniform-seed_time0] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_edge_level_temporal_hetero[uniform-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_edge_level_temporal_hetero[last-seed_time0] [33mSKIPPED[0m
test/distributed/test_dist_neighbor_sampler.py::test_dist_neighbor_sampler_edge_level_temporal_hetero[last-seed_time1] [33mSKIPPED[0m
test/distributed/test_dist_utils.py::test_remove_duplicates [33mSKIPPED[0m
test/distributed/test_dist_utils.py::test_remove_duplicates_disjoint [33mSKIPPED[0m
test/distributed/test_local_feature_store.py::test_local_feature_store_global_id [33mSKIPPED[0m
test/distributed/test_local_feature_store.py::test_local_feature_store_utils [33mSKIPPED[0m
test/distributed/test_local_feature_store.py::test_homogeneous_feature_store [33mSKIPPED[0m
test/distributed/test_local_feature_store.py::test_heterogeneous_feature_store [33mSKIPPED[0m
test/distributed/test_local_graph_store.py::test_local_graph_store [33mSKIPPED[0m
test/distributed/test_local_graph_store.py::test_homogeneous_graph_store [33mSKIPPED[0m
test/distributed/test_local_graph_store.py::test_heterogeneous_graph_store [33mSKIPPED[0m
test/distributed/test_local_graph_store.py::test_sorted_graph_store [33mSKIPPED[0m
test/distributed/test_partition.py::test_partition_data [33mSKIPPED[0m (Fast
test run)
test/distributed/test_partition.py::test_partition_hetero_data [33mSKIPPED[0m
test/distributed/test_partition.py::test_partition_data_temporal [33mSKIPPED[0m
test/distributed/test_partition.py::test_partition_data_edge_level_temporal [33mSKIPPED[0m
test/distributed/test_partition.py::test_partition_hetero_data_temporal [33mSKIPPED[0m
test/distributed/test_partition.py::test_partition_hetero_data_edge_level_temporal [33mSKIPPED[0m
test/distributed/test_partition.py::test_from_partition_data [33mSKIPPED[0m
test/distributed/test_partition.py::test_from_partition_hetero_data [33mSKIPPED[0m
test/distributed/test_partition.py::test_from_partition_temporal_data [33mSKIPPED[0m
test/distributed/test_partition.py::test_from_partition_edge_level_temporal_data [33mSKIPPED[0m
test/distributed/test_partition.py::test_from_partition_hetero_temporal_data [33mSKIPPED[0m
test/distributed/test_partition.py::test_from_partition_hetero_edge_level_temporal_data [33mSKIPPED[0m
test/distributed/test_rpc.py::test_dist_feature_lookup [33mSKIPPED[0m (Fast
test run)
test/explain/algorithm/test_attention_explainer.py::test_attention_explainer[None] [32mPASSED[0m
test/explain/algorithm/test_attention_explainer.py::test_attention_explainer[2] [32mPASSED[0m
test/explain/algorithm/test_attention_explainer.py::test_attention_explainer[index2] [32mPASSED[0m
test/explain/algorithm/test_attention_explainer.py::test_attention_explainer_supports[MaskType.object-ExplanationType.model] [32mPASSED[0m
test/explain/algorithm/test_attention_explainer.py::test_attention_explainer_supports[MaskType.object-ExplanationType.phenomenon] [32mPASSED[0m
test/explain/algorithm/test_attention_explainer.py::test_attention_explainer_supports[MaskType.common_attributes-ExplanationType.model] [32mPASSED[0m
test/explain/algorithm/test_attention_explainer.py::test_attention_explainer_supports[MaskType.common_attributes-ExplanationType.phenomenon] [32mPASSED[0m
test/explain/algorithm/test_attention_explainer.py::test_attention_explainer_supports[MaskType.attributes-ExplanationType.model] [32mPASSED[0m
test/explain/algorithm/test_attention_explainer.py::test_attention_explainer_supports[MaskType.attributes-ExplanationType.phenomenon] [32mPASSED[0m
test/explain/algorithm/test_attention_explainer.py::test_attention_explainer_attentive_fp [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum[None-model0-edge] [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum[None-model0-node_and_edge] [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum[None-model0-node] [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum[None-model1-edge] [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum[None-model1-node_and_edge] [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum[None-model1-node] [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum[1-model0-edge] [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum[1-model0-node_and_edge] [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum[1-model0-node] [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum[1-model1-edge] [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum[1-model1-node_and_edge] [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum[1-model1-node] [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[Saliency-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[Saliency-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[Saliency-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[InputXGradient-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[InputXGradient-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[InputXGradient-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[Deconvolution-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[Deconvolution-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[Deconvolution-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[FeatureAblation-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[FeatureAblation-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[FeatureAblation-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[ShapleyValueSampling-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[ShapleyValueSampling-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[ShapleyValueSampling-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[IntegratedGradients-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[IntegratedGradients-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[IntegratedGradients-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[GradientShap-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[GradientShap-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[GradientShap-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[Occlusion-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[Occlusion-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[Occlusion-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[GuidedBackprop-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[GuidedBackprop-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[GuidedBackprop-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[KernelShap-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[KernelShap-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[KernelShap-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[Lime-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[Lime-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_captum_attribution_methods[Lime-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_custom_explain_message [32mPASSED[0m
test/explain/algorithm/test_captum.py::test_to_captum_input[node] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_to_captum_input[edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum.py::test_to_captum_input[node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_unsupported_methods[FeatureAblation] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_unsupported_methods[Occlusion] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_unsupported_methods[DeepLift] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_unsupported_methods[DeepLiftShap] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_unsupported_methods[GradientShap] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_unsupported_methods[KernelShap] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_unsupported_methods[Lime] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[1-ModelTaskLevel.node-MaskType.object-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[1-ModelTaskLevel.node-None-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[1-ModelTaskLevel.node-None-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[1-ModelTaskLevel.edge-MaskType.object-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[1-ModelTaskLevel.edge-None-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[1-ModelTaskLevel.edge-None-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[1-ModelTaskLevel.graph-MaskType.object-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[1-ModelTaskLevel.graph-None-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[1-ModelTaskLevel.graph-None-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[index1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[index1-ModelTaskLevel.node-MaskType.object-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[index1-ModelTaskLevel.node-None-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[index1-ModelTaskLevel.node-None-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[index1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[index1-ModelTaskLevel.edge-MaskType.object-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[index1-ModelTaskLevel.edge-None-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[index1-ModelTaskLevel.edge-None-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[index1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[index1-ModelTaskLevel.graph-MaskType.object-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[index1-ModelTaskLevel.graph-None-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_binary_classification[index1-ModelTaskLevel.graph-None-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-MaskType.object-None-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-MaskType.object-None-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-MaskType.object-None-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-MaskType.object-None-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-MaskType.object-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-MaskType.object-None-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-None-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-None-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-None-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-None-MaskType.attributes-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-None-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-None-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-None-None-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-None-None-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-None-None-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-None-None-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-None-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.node-None-None-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-MaskType.object-None-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-MaskType.object-None-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-MaskType.object-None-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-MaskType.object-None-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-MaskType.object-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-MaskType.object-None-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-None-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-None-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-None-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-None-MaskType.attributes-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-None-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-None-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-None-None-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-None-None-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-None-None-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-None-None-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-None-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.edge-None-None-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-MaskType.object-None-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-MaskType.object-None-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-MaskType.object-None-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-MaskType.object-None-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-MaskType.object-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-MaskType.object-None-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-None-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-None-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-None-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-None-MaskType.attributes-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-None-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-None-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-None-None-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-None-None-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-None-None-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-None-None-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-None-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[1-ModelTaskLevel.graph-None-None-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-MaskType.object-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-MaskType.object-None-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-MaskType.object-None-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-MaskType.object-None-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-MaskType.object-None-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-MaskType.object-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-MaskType.object-None-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-None-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-None-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-None-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-None-MaskType.attributes-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-None-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-None-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-None-None-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-None-None-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-None-None-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-None-None-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-None-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.node-None-None-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-MaskType.object-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-MaskType.object-None-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-MaskType.object-None-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-MaskType.object-None-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-MaskType.object-None-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-MaskType.object-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-MaskType.object-None-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-None-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-None-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-None-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-None-MaskType.attributes-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-None-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-None-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-None-None-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-None-None-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-None-None-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-None-None-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-None-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.edge-None-None-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-MaskType.object-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-MaskType.object-None-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-MaskType.object-None-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-MaskType.object-None-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-MaskType.object-None-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-MaskType.object-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-MaskType.object-None-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-None-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-None-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-None-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-None-MaskType.attributes-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-None-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-None-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-None-None-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-None-None-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-None-None-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-None-None-ShapleyValueSampling] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-None-None-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_multiclass_classification[index1-ModelTaskLevel.graph-None-None-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_hetero_data[1-MaskType.object-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_hetero_data[1-MaskType.object-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_hetero_data[1-MaskType.object-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_hetero_data[1-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_hetero_data[1-MaskType.object-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_hetero_data[index1-MaskType.object-MaskType.attributes-Saliency] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_hetero_data[index1-MaskType.object-MaskType.attributes-InputXGradient] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_hetero_data[index1-MaskType.object-MaskType.attributes-Deconvolution] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_hetero_data[index1-MaskType.object-MaskType.attributes-IntegratedGradients] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_hetero_data[index1-MaskType.object-MaskType.attributes-GuidedBackprop] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_supports[MaskType.object] [33mSKIPPED[0m
test/explain/algorithm/test_captum_explainer.py::test_captum_explainer_supports[MaskType.common_attributes] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[Saliency-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[Saliency-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[Saliency-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[InputXGradient-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[InputXGradient-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[InputXGradient-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[Deconvolution-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[Deconvolution-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[Deconvolution-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[FeatureAblation-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[FeatureAblation-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[FeatureAblation-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[ShapleyValueSampling-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[ShapleyValueSampling-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[ShapleyValueSampling-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[IntegratedGradients-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[IntegratedGradients-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[IntegratedGradients-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[GradientShap-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[GradientShap-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[GradientShap-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[Occlusion-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[Occlusion-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[Occlusion-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[GuidedBackprop-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[GuidedBackprop-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[GuidedBackprop-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[KernelShap-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[KernelShap-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[KernelShap-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[Lime-node] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[Lime-edge] [33mSKIPPED[0m
test/explain/algorithm/test_captum_hetero.py::test_captum_attribution_methods_hetero[Lime-node_and_edge] [33mSKIPPED[0m
test/explain/algorithm/test_explain_algorithm_utils.py::test_set_clear_mask [31mFAILED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[None-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.probs-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.edge-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[2-ModelReturnType.raw-ModelTaskLevel.graph-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.model-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.node-ExplanationType.phenomenon-MaskType.attributes-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.object-None-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-MaskType.object-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-MaskType.object-TransformerConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-None-GCNConv] [32mPASSED[0m
test/explain/algorithm/test_gnn_explainer.py::test_gnn_explainer_binary_classification[index2-ModelReturnType.probs-ModelTaskLevel.edge-ExplanationType.model-MaskType.common_attributes-None-TransformerConv] [32mPASSED[0m
```
