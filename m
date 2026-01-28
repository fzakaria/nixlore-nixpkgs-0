From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: add pkg-config validation
Date: Wed, 28 Jan 2026 23:00:10 +0000
Message-ID: <484059.rc2738963337@nixpkgs.nixlore.dev>
In-Reply-To: <484059.patch.c4831d5909c6@nixpkgs.nixlore.dev>
References: <484059@nixpkgs.nixlore.dev> <484059.patch.c4831d5909c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484059#discussion_r2738963337
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abseil-cpp_202505/package.nix b/pkgs/by-name/ab/abseil-cpp_202505/package.nix
> @@ -19,6 +21,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    Name: ${finalAttrs.pname}
> +    Description: ${finalAttrs.meta.description}
> +    Version: @PROJECT_VERSION@
> +    Libs: -L''${libdir} -labsl_base -labsl_city -labsl_civil_time -labsl_cord_internal -labsl_cord -labsl_cordz_functions -labsl_cordz_handle -labsl_cordz_info -labsl_cordz_sample_token -labsl_crc_cord_state -labsl_crc_cpu_detect -labsl_crc_internal -labsl_crc32c -labsl_debugging_internal -labsl_decode_rust_punycode -labsl_demangle_internal -labsl_demangle_rust -labsl_die_if_null -labsl_examine_stack -labsl_exponential_biased -labsl_failure_signal_handler -labsl_flags_commandlineflag_internal -labsl_flags_commandlineflag -labsl_flags_config -labsl_flags_internal -labsl_flags_marshalling -labsl_flags_parse -labsl_flags_private_handle_accessor -labsl_flags_program_name -labsl_flags_reflection -labsl_flags_usage_internal -labsl_flags_usage -labsl_graphcycles_internal -labsl_hash -labsl_hashtable_profiler -labsl_hashtablez_sampler -labsl_int128 -labsl_kernel_timeout_internal -labsl_leak_check -labsl_log_entry -labsl_log_flags -labsl_log_globals -labsl_log_initialize -labsl_log_internal_check_op -labsl_log_internal_conditions -labsl_log_internal_fnmatch -labsl_log_internal_format -labsl_log_internal_globals -labsl_log_internal_log_sink_set -labsl_log_internal_message -labsl_log_internal_nullguard -labsl_log_internal_proto -labsl_log_internal_structured_proto -labsl_log_severity -labsl_log_sink -labsl_malloc_internal -labsl_periodic_sampler -labsl_poison -labsl_profile_builder -labsl_random_distributions -labsl_random_internal_distribution_test_util -labsl_random_internal_entropy_pool -labsl_random_internal_platform -labsl_random_internal_randen_hwaes_impl -labsl_random_internal_randen_hwaes -labsl_random_internal_randen_slow -labsl_random_internal_randen -labsl_random_internal_seed_material -labsl_random_seed_gen_exception -labsl_random_seed_sequences -labsl_raw_hash_set -labsl_raw_logging_internal -labsl_scoped_mock_log -labsl_scoped_set_env -labsl_spinlock_wait -labsl_stacktrace -labsl_status_matchers -labsl_status -labsl_statusor -labsl_str_format_internal -labsl_strerror -labsl_string_view -labsl_strings_internal -labsl_strings -labsl_symbolize -labsl_synchronization -labsl_throw_delegate -labsl_time_zone -labsl_time -labsl_tracing_internal -labsl_utf8_for_code_point -labsl_vlog_config_internal
> +    Cflags: -I''${includedir}
> +    EOF
> +  '';
> +

I would much rather add a proper patch file.

Also, can this be submitted upstream?
