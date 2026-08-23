From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plymouth: spinner theme not showing on boot
Date: Sun, 23 Aug 2026 18:54:35 +0000
Message-ID: <526076.c5387867881@nixpkgs.nixlore.dev>
In-Reply-To: <526076@nixpkgs.nixlore.dev>
References: <526076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526076#issuecomment-5387867881
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
00:00:01.491 ../src/main.c:2074:check_logging                              : checking if console messages should be redirected and logged
00:00:01.491 ../src/main.c:2086:check_logging                              : logging will be enabled!
00:00:01.491 ../src/main.c:2158:initialize_environment                     : source built on Jan  1 1980
00:00:01.491 ../src/main.c:2168:initialize_environment                     : Making sure /run/plymouth exists
00:00:01.491 ../src/libply/ply-utils.c:639:ply_create_directory            : directory '/run/plymouth' already exists
00:00:01.492 ../src/main.c:2172:initialize_environment                     : initialized minimal work environment
00:00:01.492 ../src/main.c:1922:attach_to_running_session                  : creating new terminal session
00:00:01.492 ../src/libply/ply-terminal-session.c:219:ply_terminal_session_: ptmx not passed in, creating one
00:00:01.492 ../src/libply/ply-terminal-session.c:177:open_pseudoterminal  : opening device '/dev/ptmx'
00:00:01.492 ../src/libply/ply-terminal-session.c:183:open_pseudoterminal  :  opened device '/dev/ptmx'
00:00:01.492 ../src/libply/ply-terminal-session.c:185:open_pseudoterminal  : unlocking pseudoterminal
00:00:01.492 ../src/libply/ply-terminal-session.c:192:open_pseudoterminal  : unlocked pseudoterminal
00:00:01.492 ../src/libply/ply-terminal-session.c:229:ply_terminal_session_: redirecting system console to terminal device
00:00:01.492 ../src/libply/ply-terminal-session.c:238:ply_terminal_session_: done redirecting system console to terminal device
00:00:01.492 ../src/libply/ply-terminal-session.c:368:ply_terminal_session_: logging incoming console messages
00:00:01.492 ../src/main.c:1949:attach_to_running_session                  : Creating new kmsg reader
00:00:01.492 ../src/main.c:1801:tell_systemd_to_print_details              : telling systemd to start printing details
00:00:01.492 ../src/main.c:740:get_cache_file_for_mode                     : returning cache file '/var/lib/plymouth/boot-duration'
00:00:01.492 ../src/main.c:315:load_settings                               : Trying to load /etc/plymouth/plymouthd.conf
00:00:01.492 ../src/libply/ply-key-file.c:174:ply_key_file_load_group      : trying to load group Daemon
00:00:01.492 ../src/libply/ply-key-file.c:264:ply_key_file_load_groups     : key file has no more groups
00:00:01.492 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ThemeDir'
00:00:01.492 ../src/main.c:295:get_theme_path                              : Theme is /run/plymouth/themes//blahaj/blahaj.plymouth
00:00:01.492 ../src/main.c:333:load_settings                               : Splash delay is set to 0.000000
00:00:01.493 ../src/main.c:338:load_settings                               : Device timeout is set to 8.000000
00:00:01.493 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'DeviceScale'
00:00:01.493 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'XkbExtraEscButton'
00:00:01.493 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseSimpledrm'
00:00:01.493 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseSimpledrmNoLuks'
00:00:01.497 ../src/main.c:458:find_system_default_splash                  : System configured theme file is '/run/plymouth/themes//blahaj/blahaj.plymouth'
00:00:01.501 ../src/main.c:315:load_settings                               : Trying to load /run/plymouth/plymouthd.defaults
00:00:01.505 ../src/libply/ply-key-file.c:174:ply_key_file_load_group      : trying to load group Daemon
00:00:01.507 ../src/libply/ply-key-file.c:264:ply_key_file_load_groups     : key file has no more groups
00:00:01.510 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ThemeDir'
00:00:01.512 ../src/main.c:298:get_theme_path                              : Theme /run/plymouth/themes//spinner/spinner.plymouth not found
00:00:01.517 ../src/main.c:298:get_theme_path                              : Theme /nix/store/wsg0n53q74rg6yikqw3fnqrgdmw80jbj-plymouth-26.134.222/share/plymouth/themes//spinner/spinner.plymouth not found
00:00:01.520 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'DeviceScale'
00:00:01.525 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'XkbExtraEscButton'
00:00:01.529 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseSimpledrm'
00:00:01.533 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseSimpledrmNoLuks'
00:00:01.538 ../src/main.c:932:plymouth_should_show_default_splash         : checking if plymouth should show default splash
00:00:01.542 ../src/main.c:960:plymouth_should_show_default_splash         : using default splash because kernel command line has option "splash"
00:00:01.547 ../src/libply/ply-key-file.c:174:ply_key_file_load_group      : trying to load group NONE
00:00:01.552 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'XKBLAYOUT'
00:00:01.557 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'XKBMODEL'
00:00:01.560 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'XKBVARIANT'
00:00:01.563 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'XKBOPTIONS'
00:00:01.567 ../src/libply-splash-core/ply-device-manager.c:834:parse_vcons: KEYMAP: pl2, XKBLAYOUT: (null), XKBMODEL (null), XKBVARIANT: (null), XKBOPTIONS: (null)

00:00:01.577 ../src/libply-splash-core/ply-device-manager.c:846:parse_vcons: Failed to set xkb keymap of LAYOUT: (null) MODEL: (null) VARIANT: (null) OPTIONS: (null)
00:00:01.582 ../src/libply-splash-core/ply-terminal.c:144:ply_terminal_new : terminal /dev/tty1 keymap: pl2
00:00:01.587 ../src/libply-splash-core/ply-terminal.c:650:ply_terminal_open: trying to open terminal '/dev/tty1'
00:00:01.593 ../src/libply-splash-core/ply-terminal.c:443:ply_terminal_refr: looking up terminal text geometry
00:00:01.594 ../src/libply-splash-core/ply-terminal.c:455:ply_terminal_refr: terminal is now 240x67 text cells
00:00:01.595 ../src/libply-splash-core/ply-terminal.c:493:get_active_vt    : Remembering that initial vt is 1
00:00:01.595 ../src/libply-splash-core/ply-device-manager.c:1208:create_dev: checking for consoles
00:00:01.596 ../src/libply-splash-core/ply-device-manager.c:949:add_console: opening /sys/class/tty/console/active
00:00:01.597 ../src/libply-splash-core/ply-device-manager.c:957:add_console: reading file
00:00:01.598 ../src/libply-splash-core/ply-device-manager.c:997:add_console: console /dev/tty1 found!
00:00:01.598 ../src/libply-splash-core/ply-device-manager.c:668:watch_for_u: watching for udev graphics device and input device add and remove events
00:00:01.599 ../src/libply-splash-core/ply-device-manager.c:457:create_devi: Not creating devices for subsystem input because there is no configure XKB layout
00:00:01.600 ../src/libply-splash-core/ply-device-manager.c:462:create_devi: creating objects for drm devices
00:00:01.602 ../src/libply-splash-core/ply-device-manager.c:483:create_devi: found device /sys/devices/pci0000:00/0000:00:01.1/0000:01:00.0/simple-framebuffer.0/drm/card0
00:00:01.603 ../src/libply-splash-core/ply-device-manager.c:491:create_devi: device is initialized 1
00:00:01.603 ../src/libply-splash-core/ply-device-manager.c:495:create_devi: found node /dev/dri/card0
00:00:01.604 ../src/libply-splash-core/ply-device-manager.c:380:create_devi: device subsystem is drm
00:00:01.605 ../src/libply-splash-core/ply-device-manager.c:385:create_devi: ignoring since we only handle SimpleDRM devices after timeout
00:00:01.606 ../src/libply-splash-core/ply-device-manager.c:483:create_devi: found device /sys/devices/pci0000:00/0000:00:01.1/0000:01:00.0/simple-framebuffer.0/drm/card0/card0-Unknown-1
00:00:01.607 ../src/libply-splash-core/ply-device-manager.c:491:create_devi: device is initialized 1
00:00:01.607 ../src/main.c:2618:main                                       : entering event loop
00:00:01.608 ../src/libply/ply-utils.c:1144:ply_get_kmsg_log_levels_uncache: opening /proc/sys/kernel/printk
00:00:01.609 ../src/libply/ply-utils.c:1152:ply_get_kmsg_log_levels_uncache: reading kmsg log levels
00:00:01.610 ../src/ply-boot-server.c:395:print_connection_process_identity: connection is from pid 271 (/nix/store/wsg0n53q74rg6yikqw3fnqrgdmw80jbj-plymouth-26.134.222/bin/plymouth show-splash) with parent pid 1 (/init splash splash)
00:00:01.611 ../src/ply-boot-server.c:494:ply_boot_connection_on_request   : got show splash request
00:00:01.612 ../src/main.c:887:plymouth_should_ignore_show_splash_calls    : checking if plymouth should be running
00:00:01.613 ../src/main.c:1801:tell_systemd_to_print_details              : telling systemd to start printing details
00:00:01.613 ../src/main.c:1057:on_show_splash                             : no displays available to show splash on, waiting...
00:00:01.613 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:01.613 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/init splash splash)
00:00:01.613 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:01.613 ../src/main.c:195:on_update                                   : updating status to 'plymouth-start.service'
00:00:01.613 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:01.644 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/init splash splash)
00:00:01.644 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:01.644 ../src/main.c:195:on_update                                   : updating status to 'systemd-vconsole-setup.service'
00:00:01.644 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:01.736 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/init splash splash)
00:00:01.737 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:01.737 ../src/main.c:195:on_update                                   : updating status to 'systemd-fsck-root.service'
00:00:01.737 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:02.428 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/init splash splash)
00:00:02.428 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:02.428 ../src/main.c:195:on_update                                   : updating status to 'sysroot.mount'
00:00:02.428 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:02.447 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/init splash splash)
00:00:02.447 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:02.447 ../src/main.c:195:on_update                                   : updating status to 'sysroot-run-credentials-systemd\x2djournald.service.mount'
00:00:02.448 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:02.448 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/init splash splash)
00:00:02.448 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:02.448 ../src/main.c:195:on_update                                   : updating status to 'sysroot-run.mount'
00:00:02.448 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:02.590 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/init splash splash)
00:00:02.590 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:02.590 ../src/main.c:195:on_update                                   : updating status to 'initrd-find-nixos-closure.service'
00:00:02.590 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:02.620 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/init splash splash)
00:00:02.620 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:02.620 ../src/main.c:195:on_update                                   : updating status to 'systemd-tmpfiles-setup-sysroot.service'
00:00:02.620 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:02.624 ../src/libply/ply-utils.c:1144:ply_get_kmsg_log_levels_uncache: opening /proc/sys/kernel/printk
00:00:02.624 ../src/libply/ply-utils.c:1152:ply_get_kmsg_log_levels_uncache: reading kmsg log levels
00:00:02.666 ../src/ply-boot-server.c:395:print_connection_process_identity: connection is from pid 339 (/nix/store/wsg0n53q74rg6yikqw3fnqrgdmw80jbj-plymouth-26.134.222/bin/plymouth update-root-fs --new-root-dir=/sysroot) with parent pid 1 (/init splash splash)
00:00:02.666 ../src/ply-boot-server.c:714:ply_boot_connection_on_request   : got newroot request
00:00:02.666 ../src/main.c:697:on_newroot                                  : new root mounted at "/sysroot", switching to it
00:00:02.670 ../src/main.c:740:get_cache_file_for_mode                     : returning cache file '/var/lib/plymouth/boot-duration'
00:00:02.672 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:02.673 ../src/libply/ply-utils.c:948:ply_get_process_command_line    : Could not open /proc/1/cmdline: No such file or directory
00:00:02.673 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process ((null))
00:00:02.673 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:02.673 ../src/main.c:195:on_update                                   : updating status to 'plymouth-switch-root.service'
00:00:02.673 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.083 ../src/libply/ply-utils.c:1144:ply_get_kmsg_log_levels_uncache: opening /proc/sys/kernel/printk
00:00:04.083 ../src/libply/ply-utils.c:1152:ply_get_kmsg_log_levels_uncache: reading kmsg log levels
00:00:04.553 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.553 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.553 ../src/main.c:195:on_update                                   : updating status to 'run-keys.mount'
00:00:04.553 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.553 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.553 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.553 ../src/main.c:195:on_update                                   : updating status to 'nix-store.mount'
00:00:04.553 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.604 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.604 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.604 ../src/main.c:195:on_update                                   : updating status to 'systemd-ask-password-plymouth.service'
00:00:04.604 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.612 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.612 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.612 ../src/main.c:195:on_update                                   : updating status to 'dev-hugepages.mount'
00:00:04.613 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.613 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.613 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.613 ../src/main.c:195:on_update                                   : updating status to 'dev-mqueue.mount'
00:00:04.613 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.613 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.613 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.613 ../src/main.c:195:on_update                                   : updating status to 'sys-kernel-debug.mount'
00:00:04.613 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.613 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.613 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.613 ../src/main.c:195:on_update                                   : updating status to 'sys-kernel-tracing.mount'
00:00:04.613 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.613 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.613 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.613 ../src/main.c:195:on_update                                   : updating status to 'kmod-static-nodes.service'
00:00:04.613 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.624 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.624 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.624 ../src/main.c:195:on_update                                   : updating status to 'sys-kernel-config.mount'
00:00:04.624 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.631 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.631 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.631 ../src/main.c:195:on_update                                   : updating status to 'systemd-remount-fs.service'
00:00:04.632 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.636 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.636 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.636 ../src/main.c:195:on_update                                   : updating status to 'sys-fs-fuse-connections.mount'
00:00:04.636 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.637 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.637 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.637 ../src/main.c:195:on_update                                   : updating status to 'systemd-journald.service'
00:00:04.637 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.638 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.638 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.638 ../src/main.c:195:on_update                                   : updating status to 'systemd-tmpfiles-setup-dev-early.service'
00:00:04.638 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.648 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.648 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.648 ../src/main.c:195:on_update                                   : updating status to 'systemd-random-seed.service'
00:00:04.649 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.663 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.664 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.664 ../src/main.c:195:on_update                                   : updating status to 'systemd-tmpfiles-setup-dev.service'
00:00:04.664 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.771 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.771 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.771 ../src/main.c:195:on_update                                   : updating status to 'systemd-udevd.service'
00:00:04.771 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.830 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.830 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.830 ../src/main.c:195:on_update                                   : updating status to 'systemd-udev-trigger.service'
00:00:04.830 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:04.869 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:04.869 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:04.869 ../src/main.c:195:on_update                                   : updating status to 'systemd-journal-flush.service'
00:00:04.869 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:05.087 ../src/libply/ply-utils.c:1144:ply_get_kmsg_log_levels_uncache: opening /proc/sys/kernel/printk
00:00:05.087 ../src/libply/ply-utils.c:1152:ply_get_kmsg_log_levels_uncache: reading kmsg log levels
00:00:05.130 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.130 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.130 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2ddiskseq-1\x2dpart3.swap'
00:00:05.130 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:05.130 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.130 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.130 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2dpath-pci\x2d0000:02:00.0\x2dnvme\x2d1\x2dpart-by\x2dlabel-swap.swap'
00:00:05.130 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 13
00:00:05.130 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.130 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.131 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2dpath-pci\x2d0000:02:00.0\x2dnvme\x2d1\x2dpart-by\x2dpartuuid-b2fac168\x2da685\x2d432e\x2da7b6\x2ddbced03e3d79.swap'
00:00:05.131 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:05.131 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.131 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.131 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2dpath-pci\x2d0000:02:00.0\x2dnvme\x2d1\x2dpart-by\x2dpartnum-3.swap'
00:00:05.131 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:05.131 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.131 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.131 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2dpartuuid-b2fac168\x2da685\x2d432e\x2da7b6\x2ddbced03e3d79.swap'
00:00:05.131 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 13
00:00:05.131 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.131 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.131 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2did-nvme\x2dINTEL_SSDPEKNW010T9_BTNR015406SD1P0B_1\x2dpart3.swap'
00:00:05.131 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:05.131 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.131 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.131 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2did-nvme\x2deui.0000000001000000e4d25cd70c8a5201\x2dpart3.swap'
00:00:05.131 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:05.131 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.131 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.131 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2did-nvme\x2dINTEL_SSDPEKNW010T9_BTNR015406SD1P0B\x2dpart3.swap'
00:00:05.131 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 13
00:00:05.131 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.131 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.132 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2dpath-pci\x2d0000:02:00.0\x2dnvme\x2d1\x2dpart3.swap'
00:00:05.132 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:05.132 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.132 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.132 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2dpath-pci\x2d0000:02:00.0\x2dnvme\x2d1\x2dpart-by\x2duuid-0830fb09\x2d35df\x2d4e16\x2d8a99\x2df92364faf997.swap'
00:00:05.132 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:05.132 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.132 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.132 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2ddesignator-swap.swap'
00:00:05.132 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 13
00:00:05.132 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.132 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.132 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2dlabel-swap.swap'
00:00:05.132 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:05.132 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.132 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.132 ../src/main.c:195:on_update                                   : updating status to 'dev-nvme0n1p3.swap'
00:00:05.132 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:05.132 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.132 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.132 ../src/main.c:195:on_update                                   : updating status to 'dev-disk-by\x2duuid-0830fb09\x2d35df\x2d4e16\x2d8a99\x2df92364faf997.swap'
00:00:05.132 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 13
00:00:05.153 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.153 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.153 ../src/main.c:195:on_update                                   : updating status to 'systemd-fsck@dev-disk-by\x2duuid-9a56f869\x2d2ad2\x2d4214\x2d8b6a\x2da4608301a7ff.service'
00:00:05.153 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:05.156 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.156 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.156 ../src/main.c:195:on_update                                   : updating status to 'systemd-vconsole-setup.service'
00:00:05.156 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:05.161 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.161 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.161 ../src/main.c:195:on_update                                   : updating status to 'systemd-fsck@dev-disk-by\x2duuid-3B47\x2dBA8A.service'
00:00:05.161 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:05.237 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.237 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.237 ../src/main.c:195:on_update                                   : updating status to 'systemd-backlight@leds:platform::kbd_backlight.service'
00:00:05.237 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:05.242 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:05.242 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:05.242 ../src/main.c:195:on_update                                   : updating status to 'systemd-rfkill.service'
00:00:05.242 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.308 ../src/libply/ply-utils.c:1144:ply_get_kmsg_log_levels_uncache: opening /proc/sys/kernel/printk
00:00:06.700 ../src/libply/ply-utils.c:1152:ply_get_kmsg_log_levels_uncache: reading kmsg log levels
00:00:06.713 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.713 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:06.713 ../src/main.c:195:on_update                                   : updating status to 'boot.mount'
00:00:06.713 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.730 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.730 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:06.730 ../src/main.c:195:on_update                                   : updating status to 'proc-sys-fs-binfmt_misc.mount'
00:00:06.730 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.730 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.730 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:06.730 ../src/main.c:195:on_update                                   : updating status to 'run-wrappers.mount'
00:00:06.730 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.763 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.763 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:06.763 ../src/main.c:195:on_update                                   : updating status to 'systemd-timesyncd.service'
00:00:06.763 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.778 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.778 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:06.778 ../src/main.c:195:on_update                                   : updating status to 'mediadisk.mount'
00:00:06.778 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.783 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.783 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:06.783 ../src/main.c:195:on_update                                   : updating status to 'systemd-oomd.service'
00:00:06.783 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.802 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.802 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:06.802 ../src/main.c:195:on_update                                   : updating status to 'systemd-boot-random-seed.service'
00:00:06.802 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 13
00:00:06.807 ../src/ply-boot-server.c:395:print_connection_process_identity: connection is from pid 716 (/nix/store/wsg0n53q74rg6yikqw3fnqrgdmw80jbj-plymouth-26.134.222/bin/plymouth update-root-fs --read-write) with parent pid 1 (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.807 ../src/ply-boot-server.c:486:ply_boot_connection_on_request   : got system initialized notification
00:00:06.807 ../src/main.c:860:on_system_initialized                       : system now initialized, opening log
00:00:06.807 ../src/main.c:1801:tell_systemd_to_print_details              : telling systemd to start printing details
00:00:06.807 ../src/main.c:775:get_log_file_for_state                      : returning log file '/var/log/boot.log'
00:00:06.807 ../src/main.c:845:prepare_logging                             : opening log '/var/log/boot.log'
00:00:06.808 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.809 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.809 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:06.809 ../src/main.c:195:on_update                                   : updating status to 'plymouth-read-write.service'
00:00:06.809 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.810 ../src/libply-splash-core/ply-device-manager.c:627:on_udev_eve: got change event for device /dev/dri/card1
00:00:06.810 ../src/libply-splash-core/ply-device-manager.c:380:create_devi: device subsystem is drm
00:00:06.810 ../src/libply-splash-core/ply-device-manager.c:392:create_devi: found DRM device /dev/dri/card1
00:00:06.810 ../src/libply-splash-core/ply-device-manager.c:1114:create_dev: creating devices for /dev/dri/card1 (renderer type: 1) (terminal: /dev/tty1)
00:00:06.810 ../src/libply-splash-core/ply-renderer.c:247:ply_renderer_open: trying to open renderer plugin /run/plymouth/plugins/renderers/drm.so
00:00:06.812 ../src/plugins/renderers/drm/plugin.c:896:create_backend      : creating renderer backend for device /dev/dri/card1
00:00:06.813 ../src/plugins/renderers/drm/plugin.c:980:load_driver         : Opening '/dev/dri/card1'
00:00:06.813 ../src/plugins/renderers/drm/plugin.c:990:load_driver         : drm driver: nvidia-drm
00:00:06.813 ../src/libply-splash-core/ply-terminal.c:646:ply_terminal_open: terminal /dev/tty1 is already open
00:00:06.813 ../src/plugins/renderers/drm/plugin.c:1445:create_heads_for_ac: (Re)enumerating all outputs
00:00:06.813 ../src/plugins/renderers/drm/plugin.c:1519:create_heads_for_ac: Using controller 0 for connector 128
00:00:06.813 ../src/plugins/renderers/drm/plugin.c:1519:create_heads_for_ac: Using controller 0 for connector 132
00:00:06.813 ../src/plugins/renderers/drm/plugin.c:1519:create_heads_for_ac: Using controller 0 for connector 135
00:00:06.813 ../src/plugins/renderers/drm/plugin.c:1562:create_heads_for_ac: outputs unchanged

00:00:06.813 ../src/plugins/renderers/drm/plugin.c:1618:query_device       : Could not initialize heads
00:00:06.813 ../src/libply-splash-core/ply-renderer.c:260:ply_renderer_open: could not query rendering device for plugin /run/plymouth/plugins/renderers/drm.so
00:00:06.813 ../src/plugins/renderers/drm/plugin.c:1055:close_device       : closing device
00:00:06.813 ../src/plugins/renderers/drm/plugin.c:1010:unload_backend     : unloading backend
00:00:06.813 ../src/plugins/renderers/drm/plugin.c:923:destroy_backend     : destroying renderer backend for device /dev/dri/card1
00:00:06.813 ../src/libply-splash-core/ply-renderer.c:301:ply_renderer_open: could not find suitable rendering plugin
00:00:06.813 ../src/libply-splash-core/ply-device-manager.c:1126:create_dev: could not open renderer for /dev/dri/card1
00:00:06.814 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.814 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:06.814 ../src/main.c:195:on_update                                   : updating status to 'systemd-tmpfiles-setup.service'
00:00:06.814 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.824 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.824 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:06.824 ../src/main.c:195:on_update                                   : updating status to 'systemd-binfmt.service'
00:00:06.824 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.826 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.827 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:06.827 ../src/main.c:195:on_update                                   : updating status to 'systemd-update-utmp.service'
00:00:06.827 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.873 ../src/libply-splash-core/ply-device-manager.c:627:on_udev_eve: got add event for device /dev/dri/card0
00:00:06.873 ../src/libply-splash-core/ply-device-manager.c:380:create_devi: device subsystem is drm
00:00:06.873 ../src/libply-splash-core/ply-device-manager.c:385:create_devi: ignoring since we only handle SimpleDRM devices after timeout
00:00:06.874 ../src/libply-splash-core/ply-device-manager.c:627:on_udev_eve: got add event for device /dev/fb0
00:00:06.874 ../src/libply-splash-core/ply-device-manager.c:559:verify_add_: ignoring since we only handle subsystem graphics devices after timeout
00:00:06.875 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:06.875 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:06.875 ../src/main.c:195:on_update                                   : updating status to 'systemd-modules-load.service'
00:00:06.875 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 12
00:00:06.875 ../src/libply-splash-core/ply-device-manager.c:627:on_udev_eve: got remove event for device /dev/fb0
00:00:06.876 ../src/libply-splash-core/ply-device-manager.c:627:on_udev_eve: got add event for device /dev/dri/renderD128
00:00:06.876 ../src/libply-splash-core/ply-device-manager.c:627:on_udev_eve: got add event for device /dev/dri/card1
00:00:06.876 ../src/libply-splash-core/ply-device-manager.c:380:create_devi: device subsystem is drm
00:00:06.876 ../src/libply-splash-core/ply-device-manager.c:389:create_devi: ignoring since it is a render node
00:00:06.876 ../src/libply-splash-core/ply-device-manager.c:380:create_devi: device subsystem is drm
00:00:06.876 ../src/libply-splash-core/ply-device-manager.c:392:create_devi: found DRM device /dev/dri/card1
00:00:06.876 ../src/libply-splash-core/ply-device-manager.c:1114:create_dev: creating devices for /dev/dri/card1 (renderer type: 1) (terminal: /dev/tty1)
00:00:06.876 ../src/libply-splash-core/ply-renderer.c:247:ply_renderer_open: trying to open renderer plugin /run/plymouth/plugins/renderers/drm.so
00:00:06.876 ../src/plugins/renderers/drm/plugin.c:896:create_backend      : creating renderer backend for device /dev/dri/card1
00:00:06.876 ../src/plugins/renderers/drm/plugin.c:980:load_driver         : Opening '/dev/dri/card1'
00:00:06.876 ../src/plugins/renderers/drm/plugin.c:990:load_driver         : drm driver: nvidia-drm
00:00:06.877 ../src/libply-splash-core/ply-terminal.c:646:ply_terminal_open: terminal /dev/tty1 is already open
00:00:06.877 ../src/plugins/renderers/drm/plugin.c:1445:create_heads_for_ac: (Re)enumerating all outputs
00:00:06.877 ../src/plugins/renderers/drm/plugin.c:1098:output_get_controll: connector 135 encoder 134 possible controllers 0x0000000f/0x0000000f
00:00:06.877 ../src/plugins/renderers/drm/plugin.c:543:ply_renderer_connect: link-status 0
00:00:06.877 ../src/plugins/renderers/drm/plugin.c:1160:get_preferred_mode : Found preferred mode 1920x1080 at index 0
00:00:06.877 ../src/plugins/renderers/drm/plugin.c:1500:create_heads_for_ac: Some outputs don't have controllers, picking controllers
00:00:06.877 ../src/plugins/renderers/drm/plugin.c:1519:create_heads_for_ac: Using controller 0 for connector 128
00:00:06.877 ../src/plugins/renderers/drm/plugin.c:1519:create_heads_for_ac: Using controller 0 for connector 132
00:00:06.877 ../src/plugins/renderers/drm/plugin.c:1519:create_heads_for_ac: Using controller 62 for connector 135
00:00:06.877 ../src/plugins/renderers/drm/plugin.c:587:ply_renderer_head_ad: Adding connector with id 135 to 1920x1080 head
00:00:06.877 ../src/plugins/renderers/drm/plugin.c:635:ply_renderer_head_ne: Creating 1920x1080 renderer head
00:00:06.890 ../src/plugins/renderers/drm/plugin.c:1562:create_heads_for_ac: outputs changed

00:00:06.890 ../src/plugins/renderers/drm/plugin.c:254:ply_renderer_buffer_: returning 1x1 buffer with stride 256
00:00:06.891 ../src/libply-splash-core/ply-renderer.c:267:ply_renderer_open: opened renderer plugin /run/plymouth/plugins/renderers/drm.so
00:00:06.891 ../src/main.c:1105:on_keyboard_added                          : listening for keystrokes
00:00:06.891 ../src/main.c:1109:on_keyboard_added                          : listening for escape
00:00:06.891 ../src/main.c:1113:on_keyboard_added                          : listening for backspace
00:00:06.891 ../src/main.c:1117:on_keyboard_added                          : listening for enter
00:00:06.891 ../src/libply-splash-core/ply-device-manager.c:1022:create_pix: Adding displays for 1 heads
00:00:06.891 ../src/main.c:1159:on_pixel_display_added                     : pixel display added before splash loaded, so loading splash now
00:00:06.891 ../src/main.c:932:plymouth_should_show_default_splash         : checking if plymouth should show default splash
00:00:06.891 ../src/main.c:960:plymouth_should_show_default_splash         : using default splash because kernel command line has option "splash"
00:00:06.891 ../src/main.c:485:show_default_splash                         : Showing splash screen
00:00:06.891 ../src/main.c:493:show_default_splash                         : Trying system default splash
00:00:06.891 ../src/main.c:1852:load_theme                                 : Loading boot splash theme '/run/plymouth/themes//blahaj/blahaj.plymouth'
00:00:06.893 ../src/libply/ply-key-file.c:174:ply_key_file_load_group      : trying to load group Plymouth Theme
00:00:06.893 ../src/libply/ply-key-file.c:174:ply_key_file_load_group      : trying to load group two-step
00:00:06.893 ../src/libply/ply-key-file.c:174:ply_key_file_load_group      : trying to load group boot-up
00:00:06.893 ../src/libply/ply-key-file.c:174:ply_key_file_load_group      : trying to load group shutdown
00:00:06.893 ../src/libply/ply-key-file.c:174:ply_key_file_load_group      : trying to load group reboot
00:00:06.893 ../src/libply/ply-key-file.c:174:ply_key_file_load_group      : trying to load group updates
00:00:06.893 ../src/libply/ply-key-file.c:174:ply_key_file_load_group      : trying to load group system-upgrade
00:00:06.893 ../src/libply/ply-key-file.c:174:ply_key_file_load_group      : trying to load group firmware-upgrade
00:00:06.893 ../src/libply/ply-key-file.c:264:ply_key_file_load_groups     : key file has no more groups
00:00:06.896 ../src/plugins/splash/two-step/plugin.c:1180:create_plugin    : Using '/nix/store/g32bz3012awrg99xjzg8m1dm2bwi40lg-plymouth-blahaj-theme-1.0.0/share/plymouth/themes/blahaj' as working directory
00:00:06.896 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ScaleBackgroundImage'
00:00:06.896 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ProgressBarHorizontalAlignment'
00:00:06.896 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ProgressBarVerticalAlignment'
00:00:06.896 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'SecureBootHorizontalAlignment'
00:00:06.896 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'SecureBootVerticalAlignment'
00:00:06.896 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'MonospaceFont'
00:00:06.896 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ConsoleLogTextColor'
00:00:06.896 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ConsoleLogBackgroundColor'
00:00:06.896 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ProgressBarWidth'
00:00:06.896 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ProgressBarHeight'
00:00:06.896 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'SuppressMessages'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ProgressBarShowPercentComplete'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseProgressBar'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseFirmwareBackground'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'Title'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'SubTitle'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'SuppressMessages'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ProgressBarShowPercentComplete'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseProgressBar'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseFirmwareBackground'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'Title'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'SubTitle'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'SuppressMessages'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ProgressBarShowPercentComplete'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseProgressBar'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseFirmwareBackground'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'Title'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'SubTitle'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseFirmwareBackground'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseFirmwareBackground'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'UseFirmwareBackground'
00:00:06.897 ../src/libply/ply-key-file.c:354:ply_key_file_get_raw_value   : key file does not have group 'system-reset'
00:00:06.897 ../src/libply/ply-key-file.c:354:ply_key_file_get_raw_value   : key file does not have group 'system-reset'
00:00:06.897 ../src/libply/ply-key-file.c:354:ply_key_file_get_raw_value   : key file does not have group 'system-reset'
00:00:06.897 ../src/libply/ply-key-file.c:354:ply_key_file_get_raw_value   : key file does not have group 'system-reset'
00:00:06.897 ../src/libply/ply-key-file.c:354:ply_key_file_get_raw_value   : key file does not have group 'system-reset'
00:00:06.897 ../src/libply/ply-key-file.c:354:ply_key_file_get_raw_value   : key file does not have group 'system-reset'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'DialogClearsFirmwareBackground'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ProgressFunction'
00:00:06.897 ../src/libply/ply-key-file.c:361:ply_key_file_get_raw_value   : key file does not have entry for key 'ShowAnimationPercent'
00:00:06.897 ../src/main.c:1868:load_theme                                 : attaching plugin to event loop
00:00:06.897 ../src/main.c:1871:load_theme                                 : attaching progress to plugin
00:00:06.897 ../src/libply-splash-core/ply-boot-splash.c:142:ply_boot_splas: adding 1920x1080 pixel display
00:00:06.897 ../src/plugins/splash/two-step/plugin.c:1790:add_pixel_display: adding pixel display to plugin
00:00:07.009 ../src/plugins/controls/label-pango/plugin.c:325:size_control : Text ' ' has dimensions 5x19
00:00:07.009 ../src/plugins/controls/label-pango/plugin.c:325:size_control : Text ' ' has dimensions 5x19
00:00:07.010 ../src/libply-splash-graphics/ply-console-viewer.c:85:ply_cons: Using console viewer instead of kernel framebuffer console
00:00:07.010 ../src/libply-splash-graphics/ply-label.c:89:ply_label_free   : Unloading label control plugin
00:00:07.012 ../src/plugins/controls/label-pango/plugin.c:325:size_control : Text ' ' has dimensions 8x17
00:00:07.012 ../src/plugins/controls/label-pango/plugin.c:325:size_control : Text ' ' has dimensions 8x17
00:00:07.012 ../src/libply-splash-graphics/ply-label.c:89:ply_label_free   : Unloading label control plugin
00:00:07.012 ../src/libply-splash-core/ply-device-manager.c:1373:ply_device: activating renderers
00:00:07.012 ../src/libply-splash-core/ply-boot-splash.c:547:ply_boot_splas: showing splash screen
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.012 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.013 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.014 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:597:on_contr: terminal control sequence: move cursor to column
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.015 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.016 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.017 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.018 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.019 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.020 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:07.021 ../src/plugins/splash/two-step/plugin.c:1866:show_splash_scree: loading lock image
00:00:07.021 ../src/plugins/splash/two-step/plugin.c:1871:show_splash_scree: loading box image
00:00:07.021 ../src/plugins/splash/two-step/plugin.c:1880:show_splash_scree: loading corner image
00:00:07.021 ../src/plugins/splash/two-step/plugin.c:1889:show_splash_scree: loading header image
00:00:07.021 ../src/plugins/splash/two-step/plugin.c:1898:show_splash_scree: loading background image
00:00:07.021 ../src/plugins/splash/two-step/plugin.c:1925:show_splash_scree: loading watermark image
00:00:07.021 ../src/plugins/splash/two-step/plugin.c:1933:show_splash_scree: loading secure boot warning image
00:00:07.021 ../src/plugins/splash/two-step/plugin.c:699:view_load         : loading entry
00:00:07.022 ../src/libply-splash-graphics/ply-keymap-icon.c:172:ply_keymap: loading '/nix/store/g32bz3012awrg99xjzg8m1dm2bwi40lg-plymouth-blahaj-theme-1.0.0/share/plymouth/themes/blahaj/keyboard.png': success
00:00:07.029 ../src/libply-splash-graphics/ply-keymap-icon.c:179:ply_keymap: loading '/nix/store/g32bz3012awrg99xjzg8m1dm2bwi40lg-plymouth-blahaj-theme-1.0.0/share/plymouth/themes/blahaj/keymap-render.png': success
00:00:07.029 ../src/plugins/splash/two-step/plugin.c:709:view_load         : loading progress animation
00:00:07.029 ../src/libply-splash-graphics/ply-progress-animation.c:372:ply: could not find any progress animation frames
00:00:07.029 ../src/plugins/splash/two-step/plugin.c:711:view_load         : optional progress animation wouldn't load
00:00:07.029 ../src/plugins/splash/two-step/plugin.c:720:view_load         : loading throbber
00:00:07.074 ../src/plugins/splash/two-step/plugin.c:1949:show_splash_scree: starting boot animations
00:00:07.074 ../src/plugins/splash/two-step/plugin.c:1543:start_progress_an: starting animation
00:00:07.076 ../src/plugins/renderers/drm/plugin.c:750:ply_renderer_head_ma: Creating buffer for 1920x1080 renderer head
00:00:07.076 ../src/plugins/renderers/drm/plugin.c:254:ply_renderer_buffer_: returning 1920x1080 buffer with stride 7680
00:00:07.077 ../src/plugins/renderers/drm/plugin.c:758:ply_renderer_head_ma: Mapping buffer for 1920x1080 renderer head
00:00:07.077 ../src/plugins/renderers/drm/plugin.c:941:activate            : taking master and scanning out
00:00:07.081 ../src/plugins/renderers/drm/plugin.c:712:ply_renderer_head_se: Setting scan out buffer of 1920x1080 head to our buffer
00:00:08.138 ../src/plugins/renderers/drm/plugin.c:1795:flush_head         : Needed to reset scan out buffer on 1920x1080 renderer head
00:00:08.138 ../src/libply-splash-core/ply-boot-splash.c:560:ply_boot_splas: (this is an initial showing)
00:00:08.138 ../src/libply-splash-core/ply-boot-splash.c:564:ply_boot_splas: Pausing 1 already added displays
00:00:08.138 ../src/libply-splash-core/ply-device-manager.c:1406:ply_device: activating keyboards
00:00:08.138 ../src/libply-splash-core/ply-keyboard.c:376:ply_keyboard_watc: Watching for keyboard input from renderer
00:00:08.138 ../src/plugins/splash/two-step/plugin.c:834:pause_views       : pausing views
00:00:08.140 ../src/plugins/splash/two-step/plugin.c:850:unpause_views     : unpausing views
00:00:08.140 ../src/libply-splash-core/ply-device-manager.c:1162:create_dev: activating renderer
00:00:08.140 ../src/libply-splash-core/ply-terminal.c:443:ply_terminal_refr: looking up terminal text geometry
00:00:08.140 ../src/libply-splash-core/ply-terminal.c:455:ply_terminal_refr: terminal is now 240x67 text cells
00:00:08.140 ../src/libply-splash-core/ply-device-manager.c:1058:create_tex: adding text display for terminal /dev/tty1
00:00:08.140 ../src/main.c:1189:on_text_display_added                      : text display added after splash loaded, so attaching to splash
00:00:08.140 ../src/plugins/splash/two-step/plugin.c:834:pause_views       : pausing views
00:00:08.143 ../src/plugins/splash/two-step/plugin.c:850:unpause_views     : unpausing views
00:00:08.143 ../src/libply-splash-core/ply-device-manager.c:1186:create_dev: activating keyboards
00:00:08.143 ../src/libply-splash-core/ply-device-manager.c:627:on_udev_eve: got add event for device /dev/fb0
00:00:08.143 ../src/libply-splash-core/ply-device-manager.c:559:verify_add_: ignoring since we only handle subsystem graphics devices after timeout
00:00:08.143 ../src/libply-splash-core/ply-device-manager.c:627:on_udev_eve: got remove event for device /dev/dri/card0
00:00:08.143 ../src/libply-splash-core/ply-device-manager.c:627:on_udev_eve: got change event for device /dev/dri/card1
00:00:08.143 ../src/libply-splash-core/ply-device-manager.c:627:on_udev_eve: got change event for device /dev/dri/card1
00:00:08.143 ../src/libply-splash-core/ply-device-manager.c:644:on_udev_eve: ignoring duplicate change event for device /dev/dri/card1
00:00:08.143 ../src/libply-splash-core/ply-device-manager.c:627:on_udev_eve: got change event for device /dev/dri/card1
00:00:08.143 ../src/libply-splash-core/ply-device-manager.c:644:on_udev_eve: ignoring duplicate change event for device /dev/dri/card1
00:00:08.143 ../src/plugins/renderers/drm/plugin.c:1445:create_heads_for_ac: (Re)enumerating all outputs
00:00:08.149 ../src/plugins/renderers/drm/plugin.c:1089:output_get_controll: Found already lit monitor on connector 135 using controller 62
00:00:08.149 ../src/plugins/renderers/drm/plugin.c:1098:output_get_controll: connector 135 encoder 134 possible controllers 0x0000000f/0x0000000f
00:00:08.149 ../src/plugins/renderers/drm/plugin.c:543:ply_renderer_connect: link-status 0
00:00:08.149 ../src/plugins/renderers/drm/plugin.c:1160:get_preferred_mode : Found preferred mode 1920x1080 at index 0
00:00:08.149 ../src/plugins/renderers/drm/plugin.c:1519:create_heads_for_ac: Using controller 0 for connector 128
00:00:08.149 ../src/plugins/renderers/drm/plugin.c:1519:create_heads_for_ac: Using controller 0 for connector 132
00:00:08.149 ../src/plugins/renderers/drm/plugin.c:1519:create_heads_for_ac: Using controller 62 for connector 135
00:00:08.149 ../src/plugins/renderers/drm/plugin.c:583:ply_renderer_head_ad: Head already contains connector with id 135
00:00:08.149 ../src/plugins/renderers/drm/plugin.c:1562:create_heads_for_ac: outputs unchanged

00:00:08.149 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.149 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.149 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.149 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.149 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.149 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.150 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.151 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply/ply-utils.c:1144:ply_get_kmsg_log_levels_uncache: opening /proc/sys/kernel/printk
00:00:08.152 ../src/libply/ply-utils.c:1152:ply_get_kmsg_log_levels_uncache: reading kmsg log levels
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.152 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.153 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.154 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.154 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.154 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.154 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.154 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.154 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.154 ../src/libply-splash-core/ply-terminal-emulator.c:987:on_escap: terminal escape character: carriage return
00:00:08.154 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.154 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.154 ../src/main.c:195:on_update                                   : updating status to 'systemd-sysctl.service'
00:00:08.154 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:08.154 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.154 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.154 ../src/main.c:195:on_update                                   : updating status to 'systemd-backlight@backlight:nvidia_0.service'
00:00:08.154 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 15
00:00:08.154 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.154 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.154 ../src/main.c:195:on_update                                   : updating status to 'dbus-broker.service'
00:00:08.154 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 16
00:00:08.154 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.154 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.154 ../src/main.c:195:on_update                                   : updating status to 'acpid.service'
00:00:08.154 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:08.154 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.154 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.154 ../src/main.c:195:on_update                                   : updating status to 'mandb.service'
00:00:08.154 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 15
00:00:08.154 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.154 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.154 ../src/main.c:195:on_update                                   : updating status to 'reload-systemd-vconsole-setup.service'
00:00:08.154 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 16
00:00:08.154 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.155 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.155 ../src/main.c:195:on_update                                   : updating status to 'thermald.service'
00:00:08.156 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:08.156 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.156 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.156 ../src/main.c:195:on_update                                   : updating status to 'logrotate-checkconf.service'
00:00:08.156 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 15
00:00:08.156 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.156 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.156 ../src/main.c:195:on_update                                   : updating status to 'post-boot.service'
00:00:08.156 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 16
00:00:08.156 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.156 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.156 ../src/main.c:195:on_update                                   : updating status to 'nscd.service'
00:00:08.157 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:08.157 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.157 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.157 ../src/main.c:195:on_update                                   : updating status to 'firewall.service'
00:00:08.157 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 15
00:00:08.157 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.157 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.157 ../src/main.c:195:on_update                                   : updating status to 'systemd-machined.service'
00:00:08.157 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 16
00:00:08.157 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.157 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.157 ../src/main.c:195:on_update                                   : updating status to 'NetworkManager-dispatcher.service'
00:00:08.157 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:08.157 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.157 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.157 ../src/main.c:195:on_update                                   : updating status to 'bluetooth.service'
00:00:08.157 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 15
00:00:08.157 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.157 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.157 ../src/main.c:195:on_update                                   : updating status to 'avahi-daemon.service'
00:00:08.157 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 16
00:00:08.157 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.157 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.157 ../src/main.c:195:on_update                                   : updating status to 'cups-browsed.service'
00:00:08.157 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:08.157 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.157 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.157 ../src/main.c:195:on_update                                   : updating status to 'systemd-logind.service'
00:00:08.157 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 15
00:00:08.157 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.157 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.157 ../src/main.c:195:on_update                                   : updating status to 'resolvconf.service'
00:00:08.157 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 16
00:00:08.158 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.158 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.158 ../src/main.c:195:on_update                                   : updating status to 'nscd.service'
00:00:08.158 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:08.158 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.158 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.158 ../src/main.c:195:on_update                                   : updating status to 'wpa_supplicant.service'
00:00:08.158 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 15
00:00:08.158 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.158 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.158 ../src/main.c:195:on_update                                   : updating status to 'systemd-hostnamed.service'
00:00:08.158 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 16
00:00:08.158 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.158 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.158 ../src/main.c:195:on_update                                   : updating status to 'network-local-commands.service'
00:00:08.158 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:08.158 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.158 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.158 ../src/main.c:195:on_update                                   : updating status to 'polkit.service'
00:00:08.158 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 15
00:00:08.158 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.158 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.158 ../src/main.c:195:on_update                                   : updating status to 'accounts-daemon.service'
00:00:08.158 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 16
00:00:08.158 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.158 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.158 ../src/main.c:195:on_update                                   : updating status to 'NetworkManager.service'
00:00:08.158 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:08.158 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.158 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.158 ../src/main.c:195:on_update                                   : updating status to 'systemd-user-sessions.service'
00:00:08.158 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 15
00:00:08.158 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.159 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.159 ../src/main.c:195:on_update                                   : updating status to 'display-manager.service'
00:00:08.159 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:08.159 ../src/ply-boot-server.c:395:print_connection_process_identity: connection is from pid 1170 (/nix/store/wsg0n53q74rg6yikqw3fnqrgdmw80jbj-plymouth-26.134.222/bin/plymouth --ping) with parent pid 1157 (/nix/store/8hkhq8rxw0jkb3n63lm4x87h153rdmrg-gdm-50.2/bin/gdm)
00:00:08.159 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.159 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.159 ../src/main.c:195:on_update                                   : updating status to 'cups.service'
00:00:08.159 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 17
00:00:08.159 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 15
00:00:08.170 ../src/ply-boot-server.c:395:print_connection_process_identity: connection is from pid 1175 (/nix/store/wsg0n53q74rg6yikqw3fnqrgdmw80jbj-plymouth-26.134.222/bin/plymouth deactivate) with parent pid 1157 (/nix/store/8hkhq8rxw0jkb3n63lm4x87h153rdmrg-gdm-50.2/bin/gdm)
00:00:08.170 ../src/ply-boot-server.c:504:ply_boot_connection_on_request   : got deactivate request
00:00:08.170 ../src/main.c:1405:on_deactivate                              : deactivating
00:00:08.170 ../src/libply/ply-event-loop.c:971:ply_event_loop_stop_watchin: no matching timeout found for removal
00:00:08.170 ../src/libply-splash-core/ply-device-manager.c:1448:ply_device: ply_device_manager_pause() called, stopping watching for udev events
00:00:08.171 ../src/libply/ply-event-loop.c:765:ply_event_loop_stop_watchin: stopping watching fd 11
00:00:08.171 ../src/libply/ply-event-loop.c:781:ply_event_loop_stop_watchin: removing destination for fd 11
00:00:08.171 ../src/libply/ply-event-loop.c:790:ply_event_loop_stop_watchin: no more destinations remaing for fd 11, removing source
00:00:08.171 ../src/libply-splash-core/ply-device-manager.c:1428:ply_device: deactivating keyboards
00:00:08.171 ../src/libply-splash-core/ply-keyboard.c:395:ply_keyboard_stop: No longer watching for keyboard input from renderer
00:00:08.171 ../src/libply/ply-event-loop.c:765:ply_event_loop_stop_watchin: stopping watching fd 7
00:00:08.171 ../src/libply/ply-event-loop.c:781:ply_event_loop_stop_watchin: removing destination for fd 7
00:00:08.171 ../src/libply-splash-core/ply-boot-splash.c:801:ply_boot_splas: telling splash to become idle
00:00:08.171 ../src/plugins/splash/two-step/plugin.c:2104:become_idle      : deactivation requested
00:00:08.171 ../src/plugins/splash/two-step/plugin.c:2114:become_idle      : waiting for plugin to stop
00:00:08.171 ../src/libply-splash-core/ply-boot-splash.c:777:on_idle       : splash now idle
00:00:08.181 ../src/main.c:1362:on_boot_splash_idle                        : boot splash idle
00:00:08.181 ../src/main.c:1378:on_boot_splash_idle                        : deactivating splash
00:00:08.181 ../src/plugins/renderers/drm/plugin.c:957:deactivate          : dropping master
00:00:08.181 ../src/main.c:1809:tell_systemd_to_stop_printing_details      : telling systemd to stop printing details
00:00:08.181 ../src/main.c:1984:detach_from_running_session                : stopping kmsg reader
00:00:08.181 ../src/libply/ply-event-loop.c:765:ply_event_loop_stop_watchin: stopping watching fd 10
00:00:08.181 ../src/libply/ply-event-loop.c:781:ply_event_loop_stop_watchin: removing destination for fd 10
00:00:08.181 ../src/libply/ply-event-loop.c:790:ply_event_loop_stop_watchin: no more destinations remaing for fd 10, removing source
00:00:08.181 ../src/main.c:1987:detach_from_running_session                : detaching from terminal session
00:00:08.181 ../src/libply/ply-terminal-session.c:255:ply_terminal_session_: stopping terminal logger
00:00:08.181 ../src/libply/ply-terminal-session.c:392:ply_terminal_session_: stopping logging of incoming console messages
00:00:08.181 ../src/libply/ply-event-loop.c:765:ply_event_loop_stop_watchin: stopping watching fd 9
00:00:08.181 ../src/libply/ply-event-loop.c:781:ply_event_loop_stop_watchin: removing destination for fd 9
00:00:08.181 ../src/libply/ply-event-loop.c:790:ply_event_loop_stop_watchin: no more destinations remaing for fd 9, removing source
00:00:08.181 ../src/libply/ply-terminal-session.c:260:ply_terminal_session_: unredirecting console messages
00:00:08.181 ../src/libply/ply-terminal-session.c:265:ply_terminal_session_: ptmx wasn't originally passed in, destroying created one
00:00:08.181 ../src/main.c:1332:deactivate_console                         : deactivating terminal
00:00:08.181 ../src/libply-splash-core/ply-terminal.c:719:ply_terminal_clos: restoring color palette
00:00:08.181 ../src/libply-splash-core/ply-terminal.c:723:ply_terminal_clos: stop watching tty fd
00:00:08.181 ../src/libply/ply-event-loop.c:765:ply_event_loop_stop_watchin: stopping watching fd 7
00:00:08.181 ../src/libply/ply-event-loop.c:781:ply_event_loop_stop_watchin: removing destination for fd 7
00:00:08.181 ../src/libply/ply-event-loop.c:790:ply_event_loop_stop_watchin: no more destinations remaing for fd 7, removing source
00:00:08.181 ../src/libply-splash-core/ply-terminal.c:729:ply_terminal_clos: stop watching SIGWINCH signal
00:00:08.182 ../src/libply-splash-core/ply-terminal.c:733:ply_terminal_clos: setting buffered input
00:00:08.182 ../src/ply-boot-server.c:334:ply_boot_connection_on_deactivate: deactivated
00:00:08.182 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 14
00:00:08.267 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.267 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.267 ../src/main.c:195:on_update                                   : updating status to 'run-user-60578.mount'
00:00:08.267 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 6
00:00:08.268 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.268 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.268 ../src/main.c:195:on_update                                   : updating status to 'user-runtime-dir@60578.service'
00:00:08.268 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 6
00:00:08.762 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:08.762 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:08.762 ../src/main.c:195:on_update                                   : updating status to 'user@60578.service'
00:00:08.762 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 6
00:00:09.607 ../src/libply-splash-core/ply-device-manager.c:1247:create_dev: create_devices_from_udev timeout elapsed while paused, deferring execution
00:00:09.753 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:09.753 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:09.753 ../src/main.c:195:on_update                                   : updating status to 'rtkit-daemon.service'
00:00:09.753 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 6
00:00:10.459 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:10.459 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:10.459 ../src/main.c:195:on_update                                   : updating status to 'colord.service'
00:00:10.459 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 6
00:00:10.983 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:10.983 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:10.983 ../src/main.c:195:on_update                                   : updating status to 'systemd-localed.service'
00:00:10.983 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 6
00:00:11.181 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:11.181 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:11.181 ../src/main.c:195:on_update                                   : updating status to 'upower.service'
00:00:11.181 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 6
00:00:11.372 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:11.372 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:11.372 ../src/main.c:195:on_update                                   : updating status to 'run-user-60578-doc.mount'
00:00:11.372 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 6
00:00:11.572 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:11.572 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:11.572 ../src/main.c:195:on_update                                   : updating status to 'nscd.service'
00:00:11.572 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 6
00:00:11.801 ../src/ply-boot-server.c:391:print_connection_process_identity: connection is from toplevel init process (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:11.801 ../src/ply-boot-server.c:446:ply_boot_connection_on_request   : got update request
00:00:11.801 ../src/main.c:195:on_update                                   : updating status to 'nscd.service'
00:00:11.801 ../src/libply/ply-event-loop.c:1142:ply_event_loop_free_destin: freeing destination (1, 0x55cf24be3ea0, 0x55cf24be3290) of fd 6
00:00:12.093 ../src/ply-boot-server.c:395:print_connection_process_identity: connection is from pid 2626 (/nix/store/wsg0n53q74rg6yikqw3fnqrgdmw80jbj-plymouth-26.134.222/bin/plymouth quit --retain-splash) with parent pid 1 (/run/current-system/systemd/lib/systemd/systemd --switched-root --system --deserialize=50 splash splash)
00:00:12.093 ../src/ply-boot-server.c:532:ply_boot_connection_on_request   : got quit --retain-splash request
00:00:12.093 ../src/main.c:1459:on_quit                                    : quitting (retain splash: true)
00:00:12.093 ../src/main.c:1471:on_quit                                    : system initialized so saving boot-duration file
00:00:12.093 ../src/libply/ply-utils.c:639:ply_create_directory            : directory '/var/lib/plymouth' already exists
00:00:12.093 ../src/main.c:740:get_cache_file_for_mode                     : returning cache file '/var/lib/plymouth/boot-duration'
00:00:12.093 ../src/libply/ply-progress.c:216:ply_progress_save_cache      : saving progress cache to /var/lib/plymouth/boot-duration
00:00:12.093 ../src/main.c:1481:on_quit                                    : closing log
00:00:12.093 ../src/libply-splash-core/ply-device-manager.c:1428:ply_device: deactivating keyboards
00:00:12.093 ../src/main.c:1487:on_quit                                    : unloading splash
00:00:12.093 ../src/libply-splash-core/ply-boot-splash.c:801:ply_boot_splas: telling splash to become idle
00:00:12.093 ../src/plugins/splash/two-step/plugin.c:2104:become_idle      : deactivation requested
00:00:12.093 ../src/plugins/splash/two-step/plugin.c:2106:become_idle      : plugin is already idle
00:00:12.093 ../src/libply-splash-core/ply-boot-splash.c:777:on_idle       : splash now idle
00:00:12.103 ../src/main.c:1362:on_boot_splash_idle                        : boot splash idle
00:00:12.103 ../src/main.c:1373:on_boot_splash_idle                        : quitting splash
00:00:12.103 ../src/main.c:1238:quit_splash                                : quitting splash
00:00:12.103 ../src/main.c:1240:quit_splash                                : freeing splash
00:00:12.103 ../src/libply-splash-core/ply-boot-splash.c:405:ply_boot_splas: freeing splash
00:00:12.103 ../src/libply-splash-core/ply-boot-splash.c:350:remove_pixel_d: removing pixel displays
00:00:12.103 ../src/libply-splash-core/ply-boot-splash.c:364:remove_pixel_d: Removing 1920x1080 pixel display
00:00:12.103 ../src/plugins/splash/two-step/plugin.c:1815:remove_pixel_disp: removing pixel display from plugin
00:00:12.105 ../src/plugins/splash/two-step/plugin.c:1428:destroy_plugin   : destroying plugin
00:00:12.105 ../src/plugins/splash/two-step/plugin.c:1576:stop_animation   : stopping animation
00:00:12.105 ../src/plugins/splash/two-step/plugin.c:1399:free_views       : freeing views
00:00:12.105 ../src/libply-splash-core/ply-device-manager.c:1428:ply_device: deactivating keyboards
00:00:12.105 ../src/main.c:1375:on_boot_splash_idle                        : quitting program
00:00:12.105 ../src/main.c:1304:quit_program                               : cleaning up devices
00:00:12.105 ../src/libply-splash-core/ply-device-manager.c:901:ply_device_: freeing device manager
00:00:12.105 ../src/libply-splash-core/ply-renderer.c:94:ply_renderer_free : Unloading renderer backend plugin
00:00:12.105 ../src/libply/ply-event-loop.c:971:ply_event_loop_stop_watchin: no matching timeout found for removal
00:00:12.105 ../src/main.c:1307:quit_program                               : exiting event loop
00:00:12.105 ../src/ply-boot-server.c:349:ply_boot_connection_on_quit_compl: quit complete
00:00:12.105 ../src/main.c:2620:main                                       : exited event loop
00:00:12.105 ../src/libply-splash-core/ply-boot-splash.c:405:ply_boot_splas: freeing splash
00:00:12.105 ../src/main.c:2630:main                                       : freeing terminal session
00:00:12.105 ../src/libply/ply-terminal-session.c:392:ply_terminal_session_: stopping logging of incoming console messages
00:00:12.105 ../src/main.c:2636:main                                       : exiting with code 0
```

I am using the blahaj theme but the behaviour is the same on the default
