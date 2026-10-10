From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm-tt-plugin: init at 0.1.0-unstable-2026-10-09
Date: Sat, 10 Oct 2026 12:46:02 +0000
Message-ID: <569767.c6097638948@nixpkgs.nixlore.dev>
In-Reply-To: <569767@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767#issuecomment-6097638948
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Is ok my side :
```
INFO 10-10 12:44:42 [__init__.py:52] Available plugins for group vllm.platform_plugins:
INFO 10-10 12:44:42 [__init__.py:54] - tt -> vllm_tt_plugin.entrypoints:platform_plugin
INFO 10-10 12:44:42 [__init__.py:57] All plugins in this group will be loaded. Set `VLLM_PLUGINS` to control which plugins to load.
2026-10-10 12:44:43.232 | DEBUG    | ttnn:<module>:45 - Initial ttnn.CONFIG:
Config{cache_path=/home/liberodark/.cache/ttnn,model_cache_path=/home/liberodark/.cache/ttnn/models,tmp_dir=/tmp/ttnn,enable_model_cache=false,enable_fast_runtime_mode=true,validate_program_args=false,throw_exception_on_fallback=false,enable_logging=false,enable_graph_report=false,enable_graph_python_stack_traces=false,enable_detailed_buffer_report=false,enable_detailed_tensor_report=false,enable_comparison_mode=false,comparison_mode_should_raise_exception=false,comparison_mode_pcc=0.9999,root_report_path=generated/ttnn/reports,report_name=std::nullopt,std::nullopt}
INFO 10-10 12:44:43 [__init__.py:272] Platform plugin tt is activated
```
Best Regards
