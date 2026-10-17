From: "youvegotmoxie" <youvegotmoxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Diskwatch: Cargo tests failing
Date: Sat, 17 Oct 2026 20:35:41 +0000
Message-ID: <575386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575386
X-GitHub-Login: youvegotmoxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Diskwatch fails to install because cargo tests are failing

### Steps to reproduce

Try installing `pkgs.diskwatch` on nixpkgs unstable

### Expected behaviour

That I can install this software

### Screenshots

_No response_

### Relevant log output

```console
structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ib5lb0wj0pmfsv2rzz81xr14q4labv60-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /nix/var/nix/builds/nix-1368-3173464064/source/Cargo.lock and /nix/var/nix/builds/nix-1368-3173464064/diskwatch-0.6.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 15 --target aarch64-apple-darwin --offline --profile release
[1m[92m   Compiling[0m libc v0.2.186
[1m[92m   Compiling[0m proc-macro2 v1.0.106
[1m[92m   Compiling[0m unicode-ident v1.0.24
[1m[92m   Compiling[0m quote v1.0.45
[1m[92m   Compiling[0m cfg-if v1.0.4
[1m[92m   Compiling[0m crossbeam-utils v0.8.21
[1m[92m   Compiling[0m rustversion v1.0.22
[1m[92m   Compiling[0m strsim v0.11.1
[1m[92m   Compiling[0m heck v0.5.0
[1m[92m   Compiling[0m fnv v1.0.7
[1m[92m   Compiling[0m either v1.15.0
[1m[92m   Compiling[0m signal-hook v0.3.18
[1m[92m   Compiling[0m parking_lot_core v0.9.12
[1m[92m   Compiling[0m ident_case v1.0.1
[1m[92m   Compiling[0m log v0.4.29
[1m[92m   Compiling[0m utf8parse v0.2.2
[1m[92m   Compiling[0m serde_core v1.0.228
[1m[92m   Compiling[0m autocfg v1.5.0
[1m[92m   Compiling[0m scopeguard v1.2.0
[1m[92m   Compiling[0m bitflags v2.11.1
[1m[92m   Compiling[0m rayon-core v1.13.0
[1m[92m   Compiling[0m rustix v0.38.44
[1m[92m   Compiling[0m smallvec v1.15.1
[1m[92m   Compiling[0m lock_api v0.4.14
[1m[92m   Compiling[0m anstyle-parse v1.0.0
[1m[92m   Compiling[0m core-foundation-sys v0.8.7
[1m[92m   Compiling[0m anstyle-query v1.1.5
[1m[92m   Compiling[0m anstyle v1.0.14
[1m[92m   Compiling[0m itoa v1.0.18
[1m[92m   Compiling[0m num-traits v0.2.19
[1m[92m   Compiling[0m allocator-api2 v0.2.21
[1m[92m   Compiling[0m is_terminal_polyfill v1.70.2
[1m[92m   Compiling[0m paste v1.0.15
[1m[92m   Compiling[0m foldhash v0.1.5
[1m[92m   Compiling[0m equivalent v1.0.2
[1m[92m   Compiling[0m colorchoice v1.0.5
[1m[92m   Compiling[0m instability v0.3.10
[1m[92m   Compiling[0m zmij v1.0.21
[1m[92m   Compiling[0m itertools v0.13.0
[1m[92m   Compiling[0m instant v0.1.13
[1m[92m   Compiling[0m anstream v1.0.0
[1m[92m   Compiling[0m serde_json v1.0.149
[1m[92m   Compiling[0m static_assertions v1.1.0
[1m[92m   Compiling[0m hashbrown v0.15.5
[1m[92m   Compiling[0m clap_lex v1.1.0
[1m[92m   Compiling[0m unicode-width v0.1.14
[1m[92m   Compiling[0m crossbeam-epoch v0.9.18
[1m[92m   Compiling[0m ryu v1.0.23
[1m[92m   Compiling[0m unicode-segmentation v1.13.2
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m indoc v2.0.7
[1m[92m   Compiling[0m serde v1.0.228
[1m[92m   Compiling[0m memchr v2.8.0
[1m[92m   Compiling[0m castaway v0.2.4
[1m[92m   Compiling[0m anyhow v1.0.102
[1m[92m   Compiling[0m crossbeam-deque v0.8.6
[1m[92m   Compiling[0m syn v2.0.117
[1m[92m   Compiling[0m errno v0.3.14
[1m[92m   Compiling[0m mio v1.2.0
[1m[92m   Compiling[0m signal-hook-registry v1.4.8
[1m[92m   Compiling[0m compact_str v0.8.1
[1m[92m   Compiling[0m fsevent-sys v4.1.0
[1m[92m   Compiling[0m filetime v0.2.29
[1m[92m   Compiling[0m lru v0.12.5
[1m[92m   Compiling[0m parking_lot v0.12.5
[1m[92m   Compiling[0m clap_builder v4.6.0
[1m[92m   Compiling[0m walkdir v2.5.0
[1m[92m   Compiling[0m signal-hook-mio v0.2.5
[1m[92m   Compiling[0m rayon v1.12.0
[1m[92m   Compiling[0m unicode-truncate v1.1.0
[1m[92m   Compiling[0m crossterm v0.28.1
[1m[92m   Compiling[0m notify-types v1.0.1
[1m[92m   Compiling[0m iana-time-zone v0.1.65
[1m[92m   Compiling[0m cassowary v0.3.0
[1m[92m   Compiling[0m unicode-width v0.2.0
[1m[92m   Compiling[0m notify v7.0.0
[1m[92m   Compiling[0m chrono v0.4.44
[1m[92m   Compiling[0m darling_core v0.20.11
[1m[92m   Compiling[0m sysinfo v0.32.1
[1m[92m   Compiling[0m strum_macros v0.26.4
[1m[92m   Compiling[0m serde_derive v1.0.228
[1m[92m   Compiling[0m clap_derive v4.6.1
[1m[92m   Compiling[0m strum v0.26.3
[1m[92m   Compiling[0m clap v4.6.1
[1m[92m   Compiling[0m darling_macro v0.20.11
[1m[92m   Compiling[0m darling v0.20.11
[1m[92m   Compiling[0m ratatui v0.29.0
[1m[92m   Compiling[0m diskwatch v0.6.0 (/nix/var/nix/builds/nix-1368-3173464064/source)
[1m[92m    Finished[0m `release` profile [optimized] target(s) in 31.21s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 33 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 15 --profile release --target aarch64-apple-darwin --offline -- --skip=left_right_cycle_all_tabs_without_moving_selections --
[1m[92m   Compiling[0m diskwatch v0.6.0 (/nix/var/nix/builds/nix-1368-3173464064/source)
[1m[92m    Finished[0m `release` profile [optimized] target(s) in 25.20s
[1m[92m     Running[0m unittests src/main.rs (target/aarch64-apple-darwin/release/deps/diskwatch-52df4d935771ff93)

running 230 tests
test app::tests::devices_collector_returns_something ... [32mok(B[m
test app::tests::hot_files_up_down_move_its_own_selection ... [32mok(B[m
test app::tests::dense_renders_at_the_reference_grid ... [32mok(B[m
test app::tests::lite_esc_unwinds_one_layer_at_a_time ... [32mok(B[m
test app::tests::a_box_number_zooms_it_and_pressing_it_again_restores_the_grid ... [32mok(B[m
test app::tests::lite_key_surface_does_not_leak_into_the_full_tui ... [32mok(B[m
test app::tests::dense_filter_captures_printable_keys ... [32mok(B[m
test app::tests::graph_style_survives_a_round_trip_through_the_settings_overlay ... [32mok(B[m
test app::tests::esc_clears_zoom_before_it_would_otherwise_quit ... [32mok(B[m
test app::tests::dense_esc_unwinds_the_filter_before_it_quits ... [32mok(B[m
test app::tests::dense_key_surface_does_not_leak_into_the_full_tui ... [32mok(B[m
test app::tests::lite_filter_captures_printable_keys ... [32mok(B[m
test app::tests::lite_renders_at_the_reference_grid ... [32mok(B[m
test cli_tests::a_flag_beats_the_config_file ... [32mok(B[m
test cli_tests::an_unknown_tab_is_rejected_rather_than_silently_ignored ... [32mok(B[m
test cli_tests::default_theme_defers_to_the_terminal ... [32mok(B[m
test cli_tests::the_config_file_applies_when_no_flag_contradicts_it ... [32mok(B[m
test cli_tests::the_designed_palette_is_still_one_flag_away ... [32mok(B[m
test cli_tests::the_fallback_comes_from_the_shared_constant ... [32mok(B[m
test cli_tests::the_generated_config_parses_without_warnings ... [32mok(B[m
test cli_tests::the_gradient_can_be_turned_off_against_a_config_that_turns_it_on ... [32mok(B[m
test cli_tests::watch_flags_are_repeatable_and_the_additive_form_keeps_the_defaults ... [32mok(B[m
test cli_tests::watch_roots_come_from_flag_then_env_then_config ... [32mok(B[m
test collect::devices::tests::a_pool_mounted_many_times_counts_once ... [32mok(B[m
test collect::devices::tests::bcachefs_and_an_unrelated_fs_on_one_member_both_land ... [32mok(B[m
test collect::devices::tests::bcachefs_colon_source_still_splits_with_member_map ... [32mok(B[m
test collect::devices::tests::bcachefs_multi_device_splits_across_members ... [32mok(B[m
test collect::devices::tests::bcachefs_single_device_mount_expands_to_all_members ... [32mok(B[m
test collect::devices::tests::bcachefs_subvolume_double_mount_not_double_counted ... [32mok(B[m
test collect::devices::tests::degraded_pool_members_that_are_gone_get_nothing ... [32mok(B[m
test collect::devices::tests::independent_filesystems_on_shared_members_sum ... [32mok(B[m
test collect::devices::tests::md_array_splits_across_slaves ... [32mok(B[m
test collect::devices::tests::non_zfs_attribution_is_unchanged_without_pools ... [32mok(B[m
test collect::devices::tests::plain_partition_attributes_to_parent_disk ... [32mok(B[m
test collect::devices::tests::raidz_and_class_vdevs_attribute_per_member ... [32mok(B[m
test collect::devices::tests::same_disk_partitions_sum ... [32mok(B[m
test collect::devices::tests::short_name_folds_partitions ... [32mok(B[m
test collect::devices::tests::virtual_sources_attribute_to_nothing ... [32mok(B[m
test collect::devices::tests::zfs_on_luks_resolves_through_slaves ... [32mok(B[m
test collect::devices::tests::zfs_pools_land_on_both_mirror_disks ... [32mok(B[m
test collect::filesystems::tests::config_rules_match_mounts_and_types ... [32mok(B[m
test collect::filesystems::tests::image_filesystems_are_ro_images ... [32mok(B[m
test collect::filesystems::tests::read_only_loop_and_fuse_are_ro_images ... [32mok(B[m
test collect::filesystems::tests::writable_mounts_are_not_ro_images ... [32mok(B[m
test collect::growth::tests::a_shrinking_filesystem_has_no_deadline ... [32mok(B[m
test collect::growth::tests::flat_usage_has_no_deadline ... [32mok(B[m
test collect::growth::tests::projects_days_until_full_from_the_window_slope ... [32mok(B[m
test collect::growth::tests::reports_nothing_before_the_minimum_observation ... [32mok(B[m
test collect::growth::tests::unmounted_volumes_are_forgotten ... [32mok(B[m
test collect::growth::tests::zero_sized_mounts_are_ignored ... [32mok(B[m
test collect::hot_files::tests::a_bad_root_is_named_without_silencing_the_good_ones ... [32mok(B[m
test collect::hot_files::tests::a_parent_directory_event_is_not_counted_twice ... [32mok(B[m
test collect::hot_files::tests::a_permission_error_names_the_directory_that_actually_failed ... [32mok(B[m
test collect::hot_files::tests::activity_lands_on_the_pool_that_owns_the_mount ... [32mok(B[m
test collect::hot_files::tests::an_exhausted_watch_budget_names_the_knob_that_fixes_it ... [32mok(B[m
test collect::hot_files::tests::an_unreadable_subdirectory_does_not_lose_the_root ... [31mFAILED(B[m
test collect::hot_files::tests::an_unwatched_pool_is_distinguished_from_an_idle_one ... [32mok(B[m
test collect::hot_files::tests::duplicate_roots_collapse_to_one_banner_entry ... [32mok(B[m
test collect::hot_files::tests::extra_roots_add_to_the_defaults_and_replacements_stand_in_for_them ... [32mok(B[m
test collect::hot_files::tests::nested_roots_collapse_into_parent ... [32mok(B[m
test collect::hot_files::tests::nested_roots_pruning_with_real_filesystem_paths ... [32mok(B[m
test collect::hot_files::tests::the_deepest_mount_wins_over_an_enclosing_dataset ... [32mok(B[m
test collect::hot_files::tests::zfs_mounts_become_default_roots_except_slash ... [32mok(B[m
test collect::io::diskstats_tests::a_truncated_or_garbled_line_is_skipped_not_fatal ... [32mok(B[m
test collect::io::diskstats_tests::an_old_kernel_loses_util_not_the_device ... [32mok(B[m
test collect::io::diskstats_tests::parses_a_modern_diskstats_line ... [32mok(B[m
test collect::io::diskstats_tests::service_times_land_in_the_bucket_they_name ... [32mok(B[m
test collect::io::diskstats_tests::skips_partitions_loops_and_keeps_stacked_devices ... [32mok(B[m
test collect::io::diskstats_tests::stacked_devices_stay_out_of_the_totals ... [32mok(B[m
test collect::io::diskstats_tests::the_histogram_window_slides_instead_of_accumulating ... [32mok(B[m
test collect::io::diskstats_tests::whole_devices_whose_names_end_in_a_digit_are_not_partitions ... [32mok(B[m
test collect::io::tests::device_mapper_is_whole ... [32mok(B[m
test collect::io::tests::mmc_quirks ... [32mok(B[m
test collect::io::tests::nvme_disks_and_partitions ... [32mok(B[m
test collect::io::tests::percentiles_basic ... [32mok(B[m
test collect::io::tests::percentiles_empty ... [32mok(B[m
test collect::io::tests::percentiles_with_outlier ... [32mok(B[m
test collect::io::tests::sata_disks_and_partitions ... [32mok(B[m
test collect::iokit::tests::parses_one_driver_with_media ... [32mok(B[m
test collect::iokit::tests::skips_partition_media ... [32mok(B[m
test collect::processes::tests::a_file_we_hold_open_is_attributed_to_us ... [32mok(B[m
test collect::processes::tests::a_holder_doing_no_io_is_better_than_no_owner_at_all ... [32mok(B[m
test collect::processes::tests::a_holder_that_has_since_exited_is_dropped_not_reported ... [32mok(B[m
test collect::processes::tests::a_label_never_exceeds_the_column_it_was_given ... [32mok(B[m
test collect::processes::tests::an_unwatched_path_has_no_owner ... [32mok(B[m
test collect::processes::tests::coverage_counts_what_we_could_not_read ... [32mok(B[m
test collect::processes::tests::owners_rank_on_reads_as_well_as_writes ... [32mok(B[m
test collect::processes::tests::pseudo_filesystems_are_not_indexed ... [32mok(B[m
test collect::processes::tests::scanning_our_own_process_finds_a_file_we_hold_open ... [32mok(B[m
test collect::processes::tests::the_busiest_holder_wins_the_owner_column ... [32mok(B[m
test collect::processes::tests::the_fd_scan_runs_less_often_than_the_rate_refresh ... [32mok(B[m
test collect::processes::tests::the_first_refresh_publishes_no_rates ... [32mok(B[m
test collect::processes::tests::top_writers_are_reported_without_any_path_attribution ... [32mok(B[m
test collect::smart::tests::a_permission_refusal_is_told_apart_from_no_data ... [32mok(B[m
test collect::smart::tests::a_successful_read_does_not_need_root ... [32mok(B[m
test collect::smart::tests::other_failures_are_not_blamed_on_root ... [32mok(B[m
test collect::volumes::tests::parses_degraded_with_resync ... [32mok(B[m
test collect::volumes::tests::parses_empty_when_no_arrays ... [32mok(B[m
test collect::volumes::tests::parses_two_active_arrays ... [32mok(B[m
test collect::zfs::tests::a_faulted_pool_is_still_a_pool ... [32mok(B[m
test collect::zfs::tests::allocation_classes_are_told_apart ... [32mok(B[m
test collect::zfs::tests::degraded_pools_keep_their_shape ... [32mok(B[m
test collect::zfs::tests::draid_names_reduce_to_their_layout ... [32mok(B[m
test collect::zfs::tests::every_mirror_member_holds_the_whole_allocation ... [32mok(B[m
test collect::zfs::tests::no_pools_parses_to_nothing ... [32mok(B[m
test collect::zfs::tests::raidz_splits_its_allocation_evenly ... [32mok(B[m
test collect::zfs::tests::removed_vdevs_are_skipped ... [32mok(B[m
test collect::zfs::tests::single_disk_pool_on_a_by_id_partition ... [32mok(B[m
test collect::zfs::tests::ubuntu_bpool_and_rpool_span_both_disks ... [32mok(B[m
test config::tests::a_bad_line_is_reported_and_the_rest_of_the_file_still_applies ... [32mok(B[m
test config::tests::a_full_file_parses_into_every_setting ... [32mok(B[m
test config::tests::a_leading_tilde_expands_but_nothing_else_does ... [32mok(B[m
test config::tests::an_empty_column_list_hides_every_column ... [32mok(B[m
test config::tests::an_unknown_key_lists_the_known_ones ... [32mok(B[m
test config::tests::arrays_split_on_commas_outside_strings_only ... [32mok(B[m
test config::tests::comments_and_strings_do_not_eat_each_other ... [32mok(B[m
test config::tests::tables_are_rejected_with_an_explanation_rather_than_ignored ... [32mok(B[m
test config::tests::unquoted_strings_are_rejected_so_the_file_stays_valid_toml ... [32mok(B[m
test insights::tests::ignored_mounts_raise_no_capacity_alerts ... [32mok(B[m
test insights::tests::real_mounts_still_alert_beside_ignored_ones ... [32mok(B[m
test tabs::hot::tests::a_long_process_name_is_clipped_around_its_pid ... [32mok(B[m
test tabs::hot::tests::an_uncorroborated_owner_is_dimmer_than_a_busy_one ... [32mok(B[m
test tabs::hot::tests::every_owner_label_fills_exactly_one_column_width ... [32mok(B[m
test tabs::hot::tests::path_yields_width_to_the_process_column_but_not_all_of_it ... [32mok(B[m
test tabs::overview::hot_panel_tests::ages_scale_to_the_largest_unit ... [32mok(B[m
test tabs::overview::hot_panel_tests::long_paths_keep_their_tail ... [32mok(B[m
test app::tests::arrows_on_volumes_do_not_corrupt_the_device_picker ... [32mok(B[m
test app::tests::lite_renders_on_a_wide_terminal ... [32mok(B[m
test app::tests::renders_at_design_size ... [32mok(B[m
test tabs::volumes::tests::a_pool_lists_its_busiest_files ... [32mok(B[m
test app::tests::renders_at_minimum_supported_size ... [32mok(B[m
test tabs::volumes::tests::an_unwatched_pool_says_so_instead_of_idle ... [32mok(B[m
test app::tests::renders_at_undersized_terminal_without_panic ... [32mok(B[m
test app::tests::settings_row_count_matches_the_rendered_rows ... [32mok(B[m
test app::tests::settings_values_fit_their_column ... [32mok(B[m
test app::tests::the_settings_overlay_names_the_config_file_and_its_problems ... [32mok(B[m
test ui::braille::tests::a_meter_handles_a_nan_fraction ... [32mok(B[m
test ui::braille::tests::a_non_zero_sample_always_lights_at_least_one_dot ... [32mok(B[m
test ui::braille::tests::a_one_cell_meter_does_not_divide_by_zero ... [32mok(B[m
test ui::braille::tests::bars_style_mirrors_about_the_axis_at_whole_row_resolution ... [32mok(B[m
test ui::braille::tests::both_sub_columns_are_filled ... [32mok(B[m
test ui::braille::tests::flip_mirrors_the_fill_about_the_axis ... [32mok(B[m
test ui::braille::tests::ladder_reaches_past_real_hardware ... [32mok(B[m
test ui::braille::tests::ladder_rungs_are_at_most_25_percent_apart ... [32mok(B[m
test ui::braille::tests::magnitude_ramps_still_climb ... [32mok(B[m
test ui::braille::tests::nice_ceil_survives_garbage ... [32mok(B[m
test ui::braille::tests::peak_always_lands_in_the_top_fifth_of_the_axis ... [32mok(B[m
test ui::braille::tests::ramps_stay_legible_against_the_background ... [32mok(B[m
test ui::braille::tests::single_row_graphs_colour_by_value ... [32mok(B[m
test ui::braille::tests::terminal_theme_pins_no_rgb ... [32mok(B[m
test ui::braille::tests::text_clips_instead_of_writing_off_the_buffer ... [32mok(B[m
test ui::braille::tests::the_public_entry_point_switches_style_with_the_global_setting ... [32mok(B[m
test ui::braille::tests::zero_stays_blank ... [32mok(B[m
test ui::dense::tests::a_new_reading_scrolls_the_graph_by_exactly_one_column ... [32mok(B[m
test ui::dense::tests::a_rank_landing_on_an_empty_bucket_does_not_divide_by_zero ... [32mok(B[m
test ui::dense::tests::a_sparkline_scrolls_instead_of_re_grouping ... [32mok(B[m
test ui::dense::tests::a_warming_ring_left_pads_instead_of_stretching ... [32mok(B[m
test ui::dense::tests::an_idle_disk_reports_nothing_rather_than_nan ... [32mok(B[m
test ui::dense::tests::bucket_labels_span_the_edges_without_a_gap ... [32mok(B[m
test ui::dense::tests::every_history_on_the_screen_covers_the_same_window ... [32mok(B[m
test ui::dense::tests::long_paths_lose_their_own_head_not_the_column_beside_them ... [32mok(B[m
test app::tests::the_settings_menu_reaches_the_views_and_names_them_as_the_cli_does ... [32mok(B[m
test ui::dense::tests::percentiles_are_monotonic_and_the_mean_sits_below_p99 ... [32mok(B[m
test ui::dense::tests::rates_and_sizes_survive_garbage ... [32mok(B[m
test ui::dense::tests::request_size_and_age_read_correctly ... [32mok(B[m
test ui::dense::tests::sort_label_and_sort_column_come_from_the_same_value ... [32mok(B[m
test ui::dense::tests::spark_levels_are_absolute_not_set_relative ... [32mok(B[m
test ui::dense::tests::sparkline_headers_state_the_span_they_draw ... [32mok(B[m
test ui::dense::tests::the_axis_ceiling_never_clips_the_peak ... [32mok(B[m
test ui::dense::tests::the_full_layout_tiles_the_area_exactly ... [32mok(B[m
test ui::dense::tests::the_tail_starts_at_ten_milliseconds ... [32mok(B[m
test ui::dense::tests::the_time_axis_states_the_span_it_actually_draws ... [32mok(B[m
test app::tests::lite_renders_below_its_floor_without_panicking ... [32mok(B[m
test tabs::smart::tests::smart_tab_says_root_is_why_it_is_empty ... [32mok(B[m
test tabs::volumes::tests::a_degraded_member_is_named ... [32mok(B[m
test tabs::volumes::tests::every_vdev_class_gets_a_row ... [32mok(B[m
test ui::format::tests::the_compact_rate_reads_as_prose ... [32mok(B[m
test ui::graph::tests::a_short_series_anchors_to_the_right_edge ... [32mok(B[m
test ui::graph::tests::both_styles_ground_a_zero_series_on_the_baseline ... [32mok(B[m
test ui::graph::tests::by_name_falls_back_to_bars_and_accepts_aliases ... [32mok(B[m
test ui::graph::tests::dots_fill_both_braille_sub_columns ... [32mok(B[m
test ui::graph::tests::dots_partial_height_still_spans_the_cell ... [32mok(B[m
test ui::graph::tests::dots_resolve_four_levels_where_bars_resolve_one ... [32mok(B[m
test ui::graph::tests::fade_color_endpoints_and_midpoint ... [32mok(B[m
test ui::graph::tests::fade_off_paints_every_column_the_same_colour ... [32mok(B[m
test ui::graph::tests::fade_on_dims_the_oldest_column ... [32mok(B[m
test ui::graph::tests::fade_passes_base_through_untouched_under_the_terminal_theme ... [32mok(B[m
test ui::graph::tests::name_roundtrips_and_cycle_returns_home ... [32mok(B[m
test ui::graph::tests::named_colours_keep_their_hue_when_faded ... [32mok(B[m
test ui::graph::tests::zero_sized_areas_are_a_no_op ... [32mok(B[m
test ui::lite::tests::a_wider_terminal_gains_the_column_without_narrowing_the_path ... [32mok(B[m
test ui::lite::tests::bucket_history_keeps_spikes ... [32mok(B[m
test ui::lite::tests::days_are_reported_at_honest_resolution ... [32mok(B[m
test ui::lite::tests::detail_block_fits_the_list ... [32mok(B[m
test ui::lite::tests::fields_tile_to_the_content_edge ... [32mok(B[m
test ui::lite::tests::footer_fits_the_reference_grid ... [32mok(B[m
test ui::lite::tests::growth_formats_carry_a_sign_and_a_daily_unit ... [32mok(B[m
test ui::lite::tests::headers_fit_their_columns ... [32mok(B[m
test ui::lite::tests::history_is_one_sample_per_chart_column ... [32mok(B[m
test ui::lite::tests::layout_at_reference_size_matches_spec ... [32mok(B[m
test ui::lite::tests::layout_widens_the_path_column_only ... [32mok(B[m
test ui::lite::tests::paths_truncate_from_the_left ... [32mok(B[m
test ui::lite::tests::spark_buckets_tile_the_history ... [32mok(B[m
test ui::lite::tests::the_process_column_is_absent_at_the_reference_width ... [32mok(B[m
test ui::lite::tests::truncation_is_display_width_aware ... [32mok(B[m
test ui::theme::tests::all_builtin_themes_load ... [32mok(B[m
test ui::theme::tests::cycle_visits_every_theme_and_returns_home ... [32mok(B[m
test ui::theme::tests::dark_preserves_the_design_handoff ... [32mok(B[m
test ui::theme::tests::default_matches_the_static_initialiser ... [32mok(B[m
test ui::theme::tests::every_theme_has_readable_body_text ... [32mok(B[m
test ui::theme::tests::every_theme_keeps_muted_text_legible ... [32mok(B[m
test ui::theme::tests::light_theme_emphasis_goes_darker_not_brighter ... [32mok(B[m
test ui::theme::tests::terminal_theme_accepts_common_aliases ... [32mok(B[m
test ui::theme::tests::terminal_theme_never_paints_backgrounds ... [32mok(B[m
test ui::theme::tests::terminal_theme_pins_no_rgb ... [32mok(B[m
test ui::theme::tests::unknown_falls_back_to_dark ... [32mok(B[m
test tabs::volumes::tests::pools_sit_alongside_mdraid ... [32mok(B[m
test tabs::volumes::tests::the_empty_state_no_longer_says_zfs_is_coming_later ... [32mok(B[m
test app::tests::settings_rows_match_their_action_dispatch ... [32mok(B[m
test tabs::volumes::tests::zfs_pools_list_with_their_layout ... [32mok(B[m
test ui::dense::tests::nothing_ever_overruns_a_box_border ... [32mok(B[m
test ui::dense::tests::visible_files_uses_the_whole_area_once_files_is_zoomed ... [32mok(B[m
test tabs::smart::tests::overview_and_devices_say_needs_root_instead_of_a_dash ... [32mok(B[m
test ui::dense::tests::volumes_a_tenth_of_a_percent_apart_do_not_swap_order ... [32mok(B[m
test ui::dense::tests::zooming_a_box_replaces_the_whole_grid_with_it ... [32mok(B[m
test ui::dense::tests::zram_is_neither_summed_nor_called_stacked ... [32mok(B[m
test tabs::volumes::tests::a_zpool_that_could_not_be_read_says_so ... [32mok(B[m
test app::tests::v_cycles_every_view_and_returns_to_where_it_started ... [32mok(B[m
test app::tests::every_key_the_2_0_view_advertises_actually_does_something ... [32mok(B[m
test app::tests::dense_renders_across_the_sizes_a_terminal_actually_takes ... [32mok(B[m

failures:

---- collect::hot_files::tests::an_unreadable_subdirectory_does_not_lose_the_root stdout ----

thread 'collect::hot_files::tests::an_unreadable_subdirectory_does_not_lose_the_root' (11851314) panicked at src/collect/hot_files.rs:709:23:
the skipped directory should be reported
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    collect::hot_files::tests::an_unreadable_subdirectory_does_not_lose_the_root

test result: [31mFAILED(B[m. 229 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 4.11s

[1m[91merror[0m: test failed, to rerun pass `--bin diskwatch`

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/243b3cqpjfmfffxfpyq6yjpp8ypc2x38-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/575386
