From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Mon, 20 Jul 2026 05:49:40 +0000
Message-ID: <513864.c5019173990@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-5019173990
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513864 --additional-package docusign.passthru.tests --additional-package pdfium.passthru.tests --additional-package python314Packages.pypdfium2.passthru.tests --skip-package libreoffice`
Commit: `6afe706e1c1d920e9c79c089d6da5684c00ebb7e`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- docusign.passthru.tests

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- crewai (python314Packages.crewai)
- python313Packages.crewai

  :white_check_mark: 2 tests built:

- pdfium.passthru.tests.clang
- python314Packages.pypdfium2.passthru.tests.cross

  :white_check_mark: 45 packages built:

- adscan
- alpaca
- bluebubbles
- butterfly
- convertx
- docuseal
- markitdown-mcp
- megacmd
- nixpkgs-manual
- ocrmypdf (python314Packages.ocrmypdf)
- open-webui
- paperless-ngx
- pdfding
- pdfium
- pdfium-full
- pdfium-v8
- python313Packages.camelot
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf_16
- python313Packages.opensfm
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.ocrmypdf_16
- python314Packages.opensfm
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- saber
- scantpaper
- stump
- tocpdf
- tts-mod-vault
- unstructured-api

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- docusign.passthru.tests

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 3 packages failed to build:

- adscan
- crewai (python314Packages.crewai)
- python313Packages.crewai

  :white_check_mark: 1 test built:

- pdfium.passthru.tests.clang

  :white_check_mark: 40 packages built:

- alpaca
- bluebubbles
- butterfly
- convertx
- docuseal
- markitdown-mcp
- megacmd
- nixpkgs-manual
- ocrmypdf (python314Packages.ocrmypdf)
- open-webui
- paperless-ngx
- pdfding
- pdfium
- pdfium-full
- pdfium-v8
- python313Packages.camelot
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf_16
- python313Packages.opensfm
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python314Packages.camelot
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.ocrmypdf_16
- python314Packages.opensfm
- python314Packages.pdfplumber
- python314Packages.pypdfium2 (python314Packages.pypdfium2.passthru.tests.cross)
- python314Packages.unstructured
- python314Packages.unstructured-client
- saber
- scantpaper
- tocpdf
- tts-mod-vault

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- docusign.passthru.tests
- python314Packages.pypdfium2.passthru.tests.cross

  :white_check_mark: 32 packages built:

- markitdown-mcp
- megacmd
- nixpkgs-manual
- ocrmypdf (python314Packages.ocrmypdf)
- paperless-ngx
- pdfding
- pdfium
- pdfium-full
- pdfium-v8
- python313Packages.camelot
- python313Packages.fpdf2
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.ocrmypdf
- python313Packages.ocrmypdf_16
- python313Packages.pdfplumber
- python313Packages.pypdfium2
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-inference
- python314Packages.camelot
- python314Packages.fpdf2
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.ocrmypdf_16
- python314Packages.pdfplumber
- python314Packages.pypdfium2
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api

---

crewai
<pre>Executing versionCheckPhase
Successfully managed to find version 1.14.4 in the output of the command /nix/store/7bwb1nfhcg9wnkzpnjww7zkq872yrcmg-python3.14-crewai-1.14.4/bin/crewai --version
03:42:58 - LiteLLM:WARNING: get_model_cost_map.py:271 - LiteLLM: Failed to fetch remote model cost map from https://raw.githubusercontent.com/BerriAI/litellm/main/model_prices_and_context_window.json: [Errno -3] Temporary failure in name resolution. Falling back to local backup.
crewai, version 1.14.4
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: crewai
03:43:08 - LiteLLM:WARNING: get_model_cost_map.py:271 - LiteLLM: Failed to fetch remote model cost map from https://raw.githubusercontent.com/BerriAI/litellm/main/model_prices_and_context_window.json: [Errno -3] Temporary failure in name resolution. Falling back to local backup.
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/cli/test_git.py --ignore-glob=tests/test_crew.py --ignore-glob=tests/rag/chromadb/test_client.py --ignore-glob=tests/telemetry/test_telemetry.py --ignore-glob=tests/rag/qdrant/test_client.py --ignore-glob=tests/llms/anthropic --ignore-glob=tests/llms/azure --ignore-glob=tests/llms/bedrock --ignore-glob=tests/llms/google --ignore-glob=tests/llms/litellm --ignore-glob=tests/llms/hooks/test_anthropic_interceptor.py --ignore-glob=tests/llms/hooks/test_unsupported_providers.py --ignore-glob=tests/mcp/test_amp_mcp.py --ignore-glob=tests/llms/openai --ignore-glob=tests/telemetry --ignore-glob=tests/tracing --ignore-glob=tests/test_streaming_integration.py --ignore-glob=tests/hooks --ignore-glob=tests/llms/hooks/test_openai_interceptor.py --ignore-glob=tests/test_llm.py --ignore-glob=tests/agents/test_native_tool_calling.py --ignore-glob=tests/utilities/test_agent_utils.py --ignore-glob=tests/utilities/test_events.py --ignore-glob=tests/utilities/test_summarize_integration.py --ignore-glob=tests/agents/test_lite_agent.py --ignore-glob=tests/llms/test_multimodal.py --ignore-glob=tests/llms/test_multimodal_integration.py --ignore-glob=tests/test_agent_multimodal.py --ignore-glob=tests/test_crew_multimodal.py --ignore-glob=tests/test_flow_multimodal.py --ignore-glob=tests/tools/agent_tools/test_read_file_tool.py --ignore-glob=tests/utilities/test_file_store.py --ignore-glob=tests/utilities/test_files.py -k not\ \(test_safe_repair_json_unrepairable\)\ and\ not\ \(test_valid_action_parsing_with_curly_braces\)\ and\ not\ \(test_valid_action_parsing_with_special_characters\)\ and\ not\ \(test_agent_custom_max_iterations\)\ and\ not\ \(test_agent_error_on_parsing_tool\)\ and\ not\ \(test_agent_execute_task_basic\)\ and\ not\ \(test_agent_execute_task_with_context\)\ and\ not\ \(test_agent_execute_task_with_custom_llm\)\ and\ not\ \(test_agent_execute_task_with_ollama\)\ and\ not\ \(test_agent_execute_task_with_planning\)\ and\ not\ \(test_agent_execute_task_with_planning_refine\)\ and\ not\ \(test_agent_execute_task_with_tool\)\ and\ not\ \(test_agent_execute_task_without_planning\)\ and\ not\ \(test_agent_execution\)\ and\ not\ \(test_agent_execution_with_specific_tools\)\ and\ not\ \(test_agent_execution_with_tools\)\ and\ not\ \(test_agent_from_repository\)\ and\ not\ \(test_agent_from_repository_override_attributes\)\ and\ not\ \(test_agent_from_repository_with_invalid_tools\)\ and\ not\ \(test_agent_function_calling_llm\)\ and\ not\ \(test_agent_kickoff_multi_step_task_with_planning\)\ and\ not\ \(test_agent_kickoff_with_planning\)\ and\ not\ \(test_agent_kickoff_with_planning_disabled\)\ and\ not\ \(test_agent_kickoff_with_planning_stores_plan_in_state\)\ and\ not\ \(test_agent_kickoff_without_planning\)\ and\ not\ \(test_agent_kickoff_without_planning_skips_plan_generation\)\ and\ not\ \(test_agent_knowledege_with_crewai_knowledge\)\ and\ not\ \(test_agent_moved_on_after_max_iterations\)\ and\ not\ \(test_agent_powered_by_new_o_model_family_that_allows_skipping_tool\)\ and\ not\ \(test_agent_powered_by_new_o_model_family_that_uses_tool\)\ and\ not\ \(test_agent_remembers_output_format_after_using_tools_too_many_times\)\ and\ not\ \(test_agent_repeated_tool_usage\)\ and\ not\ \(test_agent_repeated_tool_usage_check_even_with_disabled_cache\)\ and\ not\ \(test_agent_respect_the_max_rpm_set\)\ and\ not\ \(test_agent_respect_the_max_rpm_set_over_crew_rpm\)\ and\ not\ \(test_agent_step_callback\)\ and\ not\ \(test_agent_use_specific_tasks_output_as_context\)\ and\ not\ \(test_agent_with_knowledge_sources\)\ and\ not\ \(test_agent_with_knowledge_with_no_crewai_knowledge\)\ and\ not\ \(test_agent_with_ollama_llama3\)\ and\ not\ \(test_agent_with_only_crewai_knowledge\)\ and\ not\ \(test_agent_without_max_rpm_respects_crew_rpm\)\ and\ not\ \(test_cache_hitting\)\ and\ not\ \(test_custom_llm_temperature_preservation\)\ and\ not\ \(test_custom_llm_with_langchain\)\ and\ not\ \(test_disabling_cache_for_agent\)\ and\ not\ \(test_do_not_allow_crewai_trigger_context_for_first_task_hierarchical\)\ and\ not\ \(test_ensure_first_task_allow_crewai_trigger_context_is_false_does_not_inject\)\ and\ not\ \(test_executor_state_contains_plan_after_planning\)\ and\ not\ \(test_first_task_auto_inject_trigger\)\ and\ not\ \(test_first_time_user_trace_collection_user_accepts\)\ and\ not\ \(test_first_time_user_trace_collection_with_timeout\)\ and\ not\ \(test_first_time_user_trace_consolidation_logic\)\ and\ not\ \(test_get_knowledge_search_query\)\ and\ not\ \(test_handle_context_length_exceeds_limit_cli_no\)\ and\ not\ \(test_kickoff_no_response_format_returns_raw_text\)\ and\ not\ \(test_kickoff_response_format_with_planning_and_tools\)\ and\ not\ \(test_kickoff_response_format_without_planning\)\ and\ not\ \(test_llm_call\)\ and\ not\ \(test_llm_call_with_all_attributes\)\ and\ not\ \(test_llm_call_with_ollama_llama3\)\ and\ not\ \(test_logging_tool_usage\)\ and\ not\ \(test_planning_creates_minimal_steps_for_multi_step_task\)\ and\ not\ \(test_planning_disabled_skips_planning\)\ and\ not\ \(test_planning_handles_sequential_dependency_task\)\ and\ not\ \(test_reasoning_effort_high_runs_full_observation_pipeline\)\ and\ not\ \(test_reasoning_effort_low_skips_decide_and_replan\)\ and\ not\ \(test_task_allow_crewai_trigger_context\)\ and\ not\ \(test_task_allow_crewai_trigger_context_no_payload\)\ and\ not\ \(test_task_without_allow_crewai_trigger_context\)\ and\ not\ \(test_tool_result_as_answer_is_the_final_answer_for_the_agent\)\ and\ not\ \(test_tool_usage_information_is_appended_to_agent\)\ and\ not\ \(test_trace_batch_marked_as_failed_on_finalize_error\)\ and\ not\ \(test_guardrail_is_called_using_callable\)\ and\ not\ \(test_lite_agent_created_with_correct_parameters\)\ and\ not\ \(test_guardrail_reached_attempt_limit\)\ and\ not\ \(test_agent_output_when_guardrail_returns_base_model\)\ and\ not\ \(test_lite_agent_with_tools\)\ and\ not\ \(test_lite_agent_structured_output\)\ and\ not\ \(test_lite_agent_returns_usage_metrics\)\ and\ not\ \(test_guardrail_is_called_using_string\)\ and\ not\ \(test_evaluate_current_iteration\)\ and\ not\ \(test_eval_lite_agent\)\ and\ not\ \(test_eval_specific_agents_from_crew\)\ and\ not\ \(test_failed_evaluation\)\ and\ not\ \(test_docling_source\)\ and\ not\ \(test_multiple_docling_sources\)\ and\ not\ \(test_excel_knowledge_source\)\ and\ not\ \(test_azure_research_workflow_generates_steps\)\ and\ not\ \(test_telemetry_fails_due_connect_timeout\)\ and\ not\ \(test_task_tools_override_agent_tools\)\ and\ not\ \(test_crew_output_file_end_to_end\)\ and\ not\ \(test_conditional_task_last_task_when_conditional_is_true\)\ and\ not\ \(test_crew_with_failing_task_guardrails\)\ and\ not\ \(test_kickoff_for_each_single_input\)\ and\ not\ \(test_hierarchical_verbose_manager_agent\)\ and\ not\ \(test_crew_function_calling_llm\)\ and\ not\ \(test_replay_interpolates_inputs_properly\)\ and\ not\ \(test_manager_agent_delegating_to_all_agents\)\ and\ not\ \(test_crew_does_not_interpolate_without_inputs\)\ and\ not\ \(test_crew_creation\)\ and\ not\ \(test_delegation_is_not_enabled_if_there_are_only_one_agent\)\ and\ not\ \(test_tools_with_custom_caching\)\ and\ not\ \(test_api_calls_throttling\)\ and\ not\ \(test_multimodal_agent_describing_image_successfully\)\ and\ not\ \(test_warning_long_term_memory_without_entity_memory\)\ and\ not\ \(test_replay_with_context\)\ and\ not\ \(test_crew_verbose_output\)\ and\ not\ \(test_before_kickoff_callback\)\ and\ not\ \(test_hierarchical_verbose_false_manager_agent\)\ and\ not\ \(test_task_with_no_arguments\)\ and\ not\ \(test_replay_setup_context\)\ and\ not\ \(test_kickoff_for_each_multiple_inputs\)\ and\ not\ \(test_conditional_task_last_task_when_conditional_is_false\)\ and\ not\ \(test_crew_with_delegating_agents\)\ and\ not\ \(test_agents_do_not_get_delegation_tools_with_there_is_only_one_agent\)\ and\ not\ \(test_multimodal_agent_live_image_analysis\)\ and\ not\ \(test_hierarchical_process\)\ and\ not\ \(test_crew_kickoff_usage_metrics\)\ and\ not\ \(test_disabled_memory_using_contextual_memory\)\ and\ not\ \(test_ensure_exchanged_messages_are_propagated_to_external_memory\)\ and\ not\ \(test_agent_usage_metrics_are_captured_for_hierarchical_process\)\ and\ not\ \(test_crew_log_file_output\)\ and\ not\ \(test_before_kickoff_without_inputs\)\ and\ not\ \(test_cache_hitting_between_agents\)\ and\ not\ \(test_crew_kickoff_streaming_usage_metrics\)\ and\ not\ \(test_async_crews_thread_safety\)\ and\ not\ \(test_valid_action_parsing_with_unbalanced_quotes\)\ and\ not\ \(test_valid_action_parsing_with_angle_brackets\)\ and\ not\ \(test_valid_action_parsing_with_mixed_quotes\)\ and\ not\ \(test_valid_action_parsing_with_parentheses\)\ and\ not\ \(test_parsing_with_whitespace\)\ and\ not\ \(test_valid_action_parsing_special_characters\)\ and\ not\ \(test_parsing_with_special_characters\)\ and\ not\ \(test_valid_action_parsing_with_newlines\)\ and\ not\ \(test_valid_action_parsing_with_nested_quotes\)\ and\ not\ \(test_valid_action_parsing_with_quotes\)\ and\ not\ \(test_valid_action_parsing_with_escaped_characters\)\ and\ not\ \(test_create_crew\)\ and\ not\ \(test_anthropic_research_workflow_generates_steps\)\ and\ not\ \(test_gemini_models\)\ and\ not\ \(test_gemini_research_workflow_generates_steps\)\ and\ not\ \(test_gemma3\)\ and\ not\ \(test_gpt_4_1\)\ and\ not\ \(test_handle_streaming_tool_calls\)\ and\ not\ \(test_handle_streaming_tool_calls_no_available_functions\)\ and\ not\ \(test_handle_streaming_tool_calls_no_tools\)\ and\ not\ \(test_handle_streaming_tool_calls_with_error\)\ and\ not\ \(test_llm_call_when_stop_is_unsupported\)\ and\ not\ \(test_llm_call_when_stop_is_unsupported_when_additional_drop_params_is_provided\)\ and\ not\ \(test_llm_call_with_message_list\)\ and\ not\ \(test_llm_call_with_string_input\)\ and\ not\ \(test_llm_call_with_string_input_and_callbacks\)\ and\ not\ \(test_llm_call_with_tool_and_message_list\)\ and\ not\ \(test_llm_call_with_tool_and_string_input\)\ and\ not\ \(test_llm_callback_replacement\)\ and\ not\ \(test_o3_mini_reasoning_effort_high\)\ and\ not\ \(test_o3_mini_reasoning_effort_low\)\ and\ not\ \(test_o3_mini_reasoning_effort_medium\)\ and\ not\ \(test_openai_research_workflow_generates_steps\)\ and\ not\ \(test_publish_when_not_in_sync\)\ and\ not\ \(test_before_kickoff_modification\)\ and\ not\ \(test_before_kickoff_with_none_input\)\ and\ not\ \(test_multiple_before_after_kickoff\)\ and\ not\ \(test_after_kickoff_modification\)\ and\ not\ \(test_internal_crew_with_mcp\)\ and\ not\ \(test_output_json_hierarchical\)\ and\ not\ \(test_output_pydantic_sequential\)\ and\ not\ \(test_no_inject_date\)\ and\ not\ \(test_increment_tool_errors\)\ and\ not\ \(test_task_execution_times\)\ and\ not\ \(test_custom_converter_cls\)\ and\ not\ \(test_save_task_output\)\ and\ not\ \(test_inject_date\)\ and\ not\ \(test_output_pydantic_hierarchical\)\ and\ not\ \(test_json_property_without_output_json\)\ and\ not\ \(test_task_interpolation_with_hyphens\)\ and\ not\ \(test_increment_delegations_for_hierarchical_process\)\ and\ not\ \(test_save_task_json_output\)\ and\ not\ \(test_output_pydantic_to_another_task\)\ and\ not\ \(test_output_json_dict_sequential\)\ and\ not\ \(test_inject_date_custom_format\)\ and\ not\ \(test_output_json_sequential\)\ and\ not\ \(test_output_json_to_another_task\)\ and\ not\ \(test_increment_delegations_for_sequential_process\)\ and\ not\ \(test_save_task_pydantic_output\)\ and\ not\ \(test_output_json_dict_hierarchical\)\ and\ not\ \(test_task_with_max_execution_time\)\ and\ not\ \(test_task_with_max_execution_time_exceeded\)\ and\ not\ \(test_task_guardrail_process_output\)\ and\ not\ \(test_guardrail_when_an_error_occurs\)\ and\ not\ \(test_guardrail_emits_events\)\ and\ not\ \(test_delegate_work\)\ and\ not\ \(test_delegate_work_with_wrong_co_worker_variable\)\ and\ not\ \(test_ask_question_with_wrong_co_worker_variable\)\ and\ not\ \(test_ask_question\)\ and\ not\ \(test_delegate_work_withwith_coworker_as_array\)\ and\ not\ \(test_ask_question_with_coworker_as_array\)\ and\ not\ \(test_max_usage_count_is_respected\)\ and\ not\ \(test_async_tool_using_within_isolated_crew\)\ and\ not\ \(test_async_tool_using_decorator_within_flow\)\ and\ not\ \(test_async_tool_using_decorator_within_isolated_crew\)\ and\ not\ \(test_async_tool_within_flow\)\ and\ not\ \(test_ainvoke\)\ and\ not\ \(test_trace_listener_disabled_when_env_false\)\ and\ not\ \(test_trace_listener_with_authenticated_user\)\ and\ not\ \(test_trace_listener_collects_crew_events\)\ and\ not\ \(test_trace_listener_ephemeral_batch\)\ and\ not\ \(test_events_collection_batch_manager\)\ and\ not\ \(test_converter_with_llama3_2_model\)\ and\ not\ \(test_converter_with_llama3_1_model\)\ and\ not\ \(test_converter_with_nested_model\)\ and\ not\ \(test_convert_with_instructions\)\ and\ not\ \(test_crew_emits_start_kickoff_event\)\ and\ not\ \(test_crew_emits_test_kickoff_type_event\)\ and\ not\ \(test_crew_emits_start_task_event\)\ and\ not\ \(test_llm_emits_call_started_event\)\ and\ not\ \(test_register_handler_adds_new_handler\)\ and\ not\ \(test_multiple_handlers_for_same_event\)\ and\ not\ \(test_llm_emits_event_with_lite_agent\)\ and\ not\ \(test_tools_emits_finished_events\)\ and\ not\ \(test_agent_emits_execution_started_and_completed_events\)\ and\ not\ \(test_crew_emits_end_kickoff_event\)\ and\ not\ \(test_llm_emits_stream_chunk_events\)\ and\ not\ \(test_tools_emits_error_events\)\ and\ not\ \(test_crew_emits_end_task_event\)\ and\ not\ \(test_stream_llm_emits_event_with_task_and_agent_info\)\ and\ not\ \(test_llm_no_stream_chunks_when_streaming_disabled\)\ and\ not\ \(test_llm_emits_event_with_task_and_agent_info\)\ and\ not\ \(test_acreate_collection\)\ and\ not\ \(test_aget_or_create_collection_wrong_client_type\)\ and\ not\ \(test_aadd_documents_empty_list\)\ and\ not\ \(test_acreate_collection_already_exists\)\ and\ not\ \(test_aget_or_create_collection_existing\)\ and\ not\ \(test_aadd_documents_collection_not_exists\)\ and\ not\ \(test_acreate_collection_wrong_client_type\)\ and\ not\ \(test_aadd_documents\)\ and\ not\ \(test_aadd_documents_wrong_client_type\)\ and\ not\ \(test_asearch\)\ and\ not\ \(test_adelete_collection_not_exists\)\ and\ not\ \(test_asearch_with_filters\)\ and\ not\ \(test_adelete_collection_wrong_client_type\)\ and\ not\ \(test_asearch_collection_not_exists\)\ and\ not\ \(test_areset\)\ and\ not\ \(test_areset_no_collections\)\ and\ not\ \(test_aget_or_create_collection_new\)\ and\ not\ \(test_aadd_documents_with_doc_id\)\ and\ not\ \(test_asearch_wrong_client_type\)\ and\ not\ \(test_areset_wrong_client_type\)\ and\ not\ \(test_adelete_collection\)\ and\ not\ \(test_litellm_anthropic_error_handling\)\ and\ not\ \(test_litellm_auth_error_handling\)\ and\ not\ \(test_crew_agent_executor_litellm_auth_error\)\ and\ not\ \(test_agent_with_callbacks\)\ and\ not\ \(test_crew_memoization\)\ and\ not\ \(test_task_guardrail\)\ and\ not\ \(test_crew_name\)\ and\ not\ \(test_get_conversion_instructions_non_gpt\)\ and\ not\ \(test_supports_function_calling_false\)\ and\ not\ \(test_agent_events_have_event_ids\)\ and\ not\ \(test_agent_kickoff_async_delegates_to_a2a\)\ and\ not\ \(test_agent_kickoff_returns_lite_agent_output\)\ and\ not\ \(test_agent_kickoff_with_failed_a2a_endpoint\)\ and\ not\ \(test_agent_max_iterations_stops_loop\)\ and\ not\ \(test_agent_without_a2a_works_normally\)\ and\ not\ \(test_agent_without_tools_no_thought_in_output\)\ and\ not\ \(test_anthropic_agent_with_native_tool_calling\)\ and\ not\ \(test_anthropic_streaming_emits_tool_call_events\)\ and\ not\ \(test_crew_completed_after_started\)\ and\ not\ \(test_crew_events_have_event_ids\)\ and\ not\ \(test_crew_memory_with_google_vertex_embedder\)\ and\ not\ \(test_crew_parent_is_method\)\ and\ not\ \(test_fetch_agent_card\)\ and\ not\ \(test_flow_events_have_ids\)\ and\ not\ \(test_gemini_agent_with_native_tool_calling\)\ and\ not\ \(test_gemini_streaming_emits_tool_call_events\)\ and\ not\ \(test_gemini_streaming_multiple_tool_calls_unique_ids\)\ and\ not\ \(test_llm_events_have_parent\)\ and\ not\ \(test_max_usage_count_limit_enforced_in_native_tool_calling\)\ and\ not\ \(test_max_usage_count_tracked_in_native_tool_calling\)\ and\ not\ \(test_method_parent_is_flow\)\ and\ not\ \(test_native_tool_calling_error_handling\)\ and\ not\ \(test_openai_agent_with_native_tool_calling\)\ and\ not\ \(test_openai_native_tool_calling_token_usage\)\ and\ not\ \(test_openai_streaming_emits_tool_call_events\)\ and\ not\ \(test_polling_completes_task\)\ and\ not\ \(test_second_crew_after_first\)\ and\ not\ \(test_send_message_and_get_response\)\ and\ not\ \(test_simple_task_clean_output\)\ and\ not\ \(test_streaming_completes_task\)\ and\ not\ \(test_streaming_distinguishes_text_and_tool_calls\)\ and\ not\ \(test_task_output_includes_messages\)\ and\ not\ \(test_task_parent_is_crew\)\ and\ not\ \(test_tasks_have_correct_crew_parents\)\ and\ not\ \(test_tool_call_event_accumulates_arguments\)\ and\ not\ \(test_tool_call_events_have_consistent_tool_id\)\ and\ not\ \(test_tool_usage_increments_after_successful_execution\)\ and\ not\ \(test_two_crews_have_different_ids\)\ and\ not\ \(test_concurrent_ainvoke_calls\)\ and\ not\ \(test_azure_agent_with_native_tool_calling\)\ and\ not\ \(test_azure_agent_kickoff_with_tools_mocked\)\ and\ not\ \(test_azure_streaming_emits_tool_call_events\)\ and\ not\ \(test_older_than\) --override-ini=addopts= --numprocesses=20
ImportError while loading conftest &#x27;/build/source/conftest.py&#x27;.
../../conftest.py:19: in &lt;module&gt;
    import vcr.stubs.httpcore_stubs as httpx_stubs  # type: ignore[import-untyped]
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   ModuleNotFoundError: No module named &#x27;vcr.stubs.httpcore_stubs&#x27;</pre>
