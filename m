From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/switch: can't switch system using root account after #442756
Date: Tue, 30 Sep 2025 08:01:56 +0000
Message-ID: <447360.c3350513964@nixpkgs.nixlore.dev>
In-Reply-To: <447360@nixpkgs.nixlore.dev>
References: <447360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447360#issuecomment-3350513964
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Sep 30 15:58:51 pba systemd[1]: Stopping User Manager for UID 0...
Sep 30 15:58:51 pba systemd[1417263]: Activating special unit Exit the Session...
Sep 30 15:58:51 pba systemd[1417263]: Stopped target Main User Target.
Sep 30 15:58:51 pba systemd[1417263]: Stopping D-Bus User Message Bus...
Sep 30 15:58:51 pba systemd[1417263]: Stopped D-Bus User Message Bus.
Sep 30 15:58:51 pba systemd[1417263]: Removed slice User Core Session Slice.
Sep 30 15:58:51 pba systemd[1417263]: Stopped target Basic System.
Sep 30 15:58:51 pba systemd[1417263]: Stopped target Paths.
Sep 30 15:58:51 pba systemd[1417263]: Stopped target Sockets.
Sep 30 15:58:51 pba systemd[1417263]: Stopped target Timers.
Sep 30 15:58:51 pba systemd[1417263]: Stopped Daily Cleanup of User's Temporary Directories.
Sep 30 15:58:51 pba systemd[1417263]: Closed D-Bus User Message Bus Socket.
Sep 30 15:58:51 pba systemd[1417263]: Closed GnuPG cryptographic agent and passphrase cache (restricted).
Sep 30 15:58:51 pba systemd[1417263]: Closed GnuPG cryptographic agent (ssh-agent emulation).
Sep 30 15:58:51 pba systemd[1417263]: Closed GnuPG cryptographic agent and passphrase cache.
Sep 30 15:58:51 pba systemd[1417263]: Closed Speech Dispatcher Socket.
Sep 30 15:58:51 pba systemd[1417263]: Stopped Create User Files and Directories.
Sep 30 15:58:51 pba systemd[1417263]: Removed slice User Application Slice.
Sep 30 15:58:51 pba systemd[1417263]: Reached target Shutdown.
Sep 30 15:58:51 pba systemd[1417263]: Finished Exit the Session.
Sep 30 15:58:51 pba systemd[1417263]: Reached target Exit the Session.
Sep 30 15:58:52 pba (sd-pam)[1417266]: pam_unix(systemd-user:session): session closed for user root
Sep 30 15:58:52 pba systemd-logind[1184]: Removed session 91.
Sep 30 15:58:52 pba systemd[1]: user@0.service: Deactivated successfully.
Sep 30 15:58:52 pba systemd[1]: Stopped User Manager for UID 0.
Sep 30 15:58:52 pba systemd[1]: Stopping User Runtime Directory /run/user/0...
Sep 30 15:58:52 pba systemd[1]: run-user-0.mount: Deactivated successfully.
Sep 30 15:58:52 pba systemd[1]: user-runtime-dir@0.service: Deactivated successfully.
Sep 30 15:58:52 pba systemd[1]: Stopped User Runtime Directory /run/user/0.
Sep 30 15:58:52 pba nix-daemon[1383]: accepted connection from pid 1419642, user wrvsrx (trusted)
Sep 30 15:58:52 pba nix-daemon[1383]: accepted connection from pid 1419648, user wrvsrx (trusted)
Sep 30 15:58:54 pba nix-daemon[1383]: accepted connection from pid 1419655, user wrvsrx (trusted)
Sep 30 15:58:55 pba sshd-session[1419670]: Connection from 101.6.43.60 port 58940 on 101.6.43.60 port 22223 rdomain ""
Sep 30 15:58:55 pba sshd-session[1419670]: Accepted key RSA SHA256:hGsjo4qXy/wksUxOrGuuKkUbVQI2lga6vwll1YRVw5k found at /root/.ssh/authorized_keys:1
Sep 30 15:58:55 pba sshd-session[1419670]: Postponed publickey for root from 101.6.43.60 port 58940 ssh2 [preauth]
Sep 30 15:58:56 pba sshd-session[1419670]: Accepted key RSA SHA256:hGsjo4qXy/wksUxOrGuuKkUbVQI2lga6vwll1YRVw5k found at /root/.ssh/authorized_keys:1
Sep 30 15:58:56 pba sshd-session[1419670]: Accepted publickey for root from 101.6.43.60 port 58940 ssh2: RSA SHA256:hGsjo4qXy/wksUxOrGuuKkUbVQI2lga6vwll1YRVw5k
Sep 30 15:58:56 pba sshd-session[1419670]: pam_unix(sshd:session): session opened for user root(uid=0) by (uid=0)
Sep 30 15:58:56 pba systemd[1]: Starting User Runtime Directory /run/user/0...
Sep 30 15:58:56 pba systemd-logind[1184]: New session 93 of user root.
Sep 30 15:58:56 pba systemd[1]: Finished User Runtime Directory /run/user/0.
Sep 30 15:58:56 pba systemd[1]: Starting User Manager for UID 0...
Sep 30 15:58:56 pba (systemd)[1419681]: pam_unix(systemd-user:session): session opened for user root(uid=0) by (uid=0)
Sep 30 15:58:56 pba systemd-logind[1184]: New session 94 of user root.
Sep 30 15:58:56 pba systemd[1419681]: Queued start job for default target Main User Target.
Sep 30 15:58:56 pba systemd[1419681]: Created slice User Application Slice.
Sep 30 15:58:56 pba systemd[1419681]: Started Daily Cleanup of User's Temporary Directories.
Sep 30 15:58:56 pba systemd[1419681]: Reached target Paths.
Sep 30 15:58:56 pba systemd[1419681]: Reached target Timers.
Sep 30 15:58:56 pba systemd[1419681]: Starting D-Bus User Message Bus Socket...
Sep 30 15:58:56 pba systemd[1419681]: Listening on GnuPG cryptographic agent and passphrase cache (restricted).
Sep 30 15:58:56 pba systemd[1419681]: Listening on GnuPG cryptographic agent (ssh-agent emulation).
Sep 30 15:58:56 pba systemd[1419681]: Listening on GnuPG cryptographic agent and passphrase cache.
Sep 30 15:58:56 pba systemd[1419681]: PipeWire PulseAudio was skipped because of an unmet condition check (ConditionUser=!root).
Sep 30 15:58:56 pba systemd[1419681]: PipeWire Multimedia System Sockets was skipped because of an unmet condition check (ConditionUser=!root).
Sep 30 15:58:56 pba systemd[1419681]: Listening on Speech Dispatcher Socket.
Sep 30 15:58:56 pba systemd[1419681]: Starting Create User Files and Directories...
Sep 30 15:58:56 pba systemd[1419681]: Listening on D-Bus User Message Bus Socket.
Sep 30 15:58:56 pba systemd[1419681]: Finished Create User Files and Directories.
Sep 30 15:58:56 pba systemd[1419681]: Reached target Sockets.
Sep 30 15:58:56 pba systemd[1419681]: Reached target Basic System.
Sep 30 15:58:56 pba systemd[1419681]: Run user-specific NixOS activation was skipped because of an unmet condition check (ConditionUser=!@system).
Sep 30 15:58:56 pba systemd[1419681]: Reached target Main User Target.
Sep 30 15:58:56 pba systemd[1419681]: Startup finished in 237ms.
Sep 30 15:58:56 pba systemd[1]: Started User Manager for UID 0.
Sep 30 15:58:56 pba systemd[1]: Started Session 93 of User root.
Sep 30 15:58:56 pba sshd-session[1419670]: User child is on pid 1419693
Sep 30 15:58:56 pba sshd-session[1419693]: Starting session: command for root from 101.6.43.60 port 58940 id 0
Sep 30 15:58:56 pba sshd-session[1419693]: Close session: user root from 101.6.43.60 port 58940 id 0
Sep 30 15:58:56 pba sshd-session[1419693]: Starting session: command for root from 101.6.43.60 port 58940 id 0
Sep 30 15:58:56 pba sshd-session[1419693]: Close session: user root from 101.6.43.60 port 58940 id 0
Sep 30 15:58:57 pba sshd-session[1419693]: Starting session: command for root from 101.6.43.60 port 58940 id 0
Sep 30 15:58:57 pba sudo[1419706]:     root : PWD=/root ; USER=root ; COMMAND=/run/current-system/sw/bin/nix-env -p /nix/var/nix/profiles/system --set /nix/store/gpbn4x8clydq8rrfml4mhji5bhgn1x0w-nixos-system-pba-25.11.20250929.8c51b7f
Sep 30 15:58:57 pba sudo[1419706]: pam_unix(sudo:session): session opened for user root(uid=0) by root(uid=0)
Sep 30 15:58:57 pba sudo[1419706]: pam_unix(sudo:session): session closed for user root
Sep 30 15:58:57 pba sshd-session[1419693]: Close session: user root from 101.6.43.60 port 58940 id 0
Sep 30 15:58:57 pba sshd-session[1419693]: Starting session: command for root from 101.6.43.60 port 58940 id 0
Sep 30 15:58:57 pba sshd-session[1419693]: Close session: user root from 101.6.43.60 port 58940 id 0
Sep 30 15:58:57 pba sshd-session[1419693]: Starting session: command for root from 101.6.43.60 port 58940 id 0
Sep 30 15:58:57 pba sudo[1419719]:     root : PWD=/root ; USER=root ; COMMAND=/run/current-system/sw/bin/env NIXOS_INSTALL_BOOTLOADER=0 systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/gpbn4x8clydq8rrfml4mhji5bhgn1x0w-nixos-system-pba-25.11.20250929.8c51b7f/bin/switch-to-configuration switch
Sep 30 15:58:57 pba sudo[1419719]: pam_unix(sudo:session): session opened for user root(uid=0) by root(uid=0)
Sep 30 15:58:57 pba systemd[1]: nixos-rebuild-switch-to-configuration.service: Failed to open /run/systemd/transient/nixos-rebuild-switch-to-configuration.service: No such file or directory
Sep 30 15:58:57 pba systemd[1]: Starting [systemd-run] /nix/store/gpbn4x8clydq8rrfml4mhji5bhgn1x0w-nixos-system-pba-25.11.20250929.8c51b7f/bin/switch-to-configuration switch...
Sep 30 15:58:57 pba systemd[1]: Started [systemd-run] /nix/store/gpbn4x8clydq8rrfml4mhji5bhgn1x0w-nixos-system-pba-25.11.20250929.8c51b7f/bin/switch-to-configuration switch.
Sep 30 15:58:57 pba nixos[1419722]: switching to system configuration /nix/store/gpbn4x8clydq8rrfml4mhji5bhgn1x0w-nixos-system-pba-25.11.20250929.8c51b7f
Sep 30 15:58:57 pba systemd[1]: Stopped target Remote File Systems.
Sep 30 15:58:57 pba systemd[1]: Stopped target Local File Systems.
Sep 30 15:58:58 pba polkitd[1392100]: Reloading rules
Sep 30 15:58:58 pba polkitd[1392100]: Collecting garbage unconditionally...
Sep 30 15:58:58 pba polkitd[1392100]: Loading rules from directory /etc/polkit-1/rules.d
Sep 30 15:58:58 pba polkitd[1392100]: Loading rules from directory /run/polkit-1/rules.d
Sep 30 15:58:58 pba polkitd[1392100]: Error opening rules directory: Error opening directory “/run/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
Sep 30 15:58:58 pba polkitd[1392100]: Loading rules from directory /usr/local/share/polkit-1/rules.d
Sep 30 15:58:58 pba polkitd[1392100]: Error opening rules directory: Error opening directory “/usr/local/share/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
Sep 30 15:58:58 pba polkitd[1392100]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
Sep 30 15:58:58 pba polkitd[1392100]: Finished loading, compiling and executing 5 rules
Sep 30 15:58:58 pba polkitd[1392100]: Reloading rules
Sep 30 15:58:58 pba polkitd[1392100]: Collecting garbage unconditionally...
Sep 30 15:58:58 pba polkitd[1392100]: Loading rules from directory /etc/polkit-1/rules.d
Sep 30 15:58:58 pba polkitd[1392100]: Loading rules from directory /run/polkit-1/rules.d
Sep 30 15:58:58 pba polkitd[1392100]: Error opening rules directory: Error opening directory “/run/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
Sep 30 15:58:58 pba polkitd[1392100]: Loading rules from directory /usr/local/share/polkit-1/rules.d
Sep 30 15:58:58 pba polkitd[1392100]: Error opening rules directory: Error opening directory “/usr/local/share/polkit-1/rules.d”: No such file or directory (g-file-error-quark, 4)
Sep 30 15:58:58 pba polkitd[1392100]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
Sep 30 15:58:58 pba polkitd[1392100]: Finished loading, compiling and executing 5 rules
Sep 30 15:58:59 pba systemd[1]: Reload requested from client PID 1419722 ('.switch-to-conf') (unit nixos-rebuild-switch-to-configuration.service)...
Sep 30 15:58:59 pba systemd[1]: Reloading...
Sep 30 15:58:59 pba systemd[1]: /etc/systemd/system/cloudflare-ddns.timer:7: Unknown key 'Requires' in section [Timer], ignoring.
Sep 30 15:58:59 pba systemd[1]: /etc/systemd/system/cups.socket:5: ListenStream= references a path below legacy directory /var/run/, updating /var/run/cups/cups.sock → /run/cups/cups.sock; please update the unit file accordingly.
Sep 30 15:58:59 pba systemd[1]: Reloading finished in 230 ms.
Sep 30 15:58:59 pba systemd[1419681]: Created slice User Core Session Slice.
Sep 30 15:58:59 pba systemd[1419681]: Starting D-Bus User Message Bus...
Sep 30 15:58:59 pba systemd[1419681]: Started D-Bus User Message Bus.
Sep 30 15:58:59 pba dbus-daemon[1419940]: [session uid=0 pid=1419940] Successfully activated service 'org.freedesktop.systemd1'
Sep 30 15:58:59 pba systemd[1419681]: Reexecution requested from client PID 1419939 ('switch-to-confi')...
Sep 30 15:58:59 pba systemd[1419681]: Reexecuting.
Sep 30 15:58:59 pba systemd[1392]: Reexecution requested from client PID 1419946 ('switch-to-confi')...
Sep 30 15:58:59 pba systemd[1392]: Reexecuting.
Sep 30 15:58:59 pba systemd[1392]: Starting Run user-specific NixOS activation...
Sep 30 15:58:59 pba systemd[1392]: Finished Run user-specific NixOS activation.
Sep 30 15:58:59 pba systemd[2288]: Reexecution requested from client PID 1419955 ('switch-to-confi')...
Sep 30 15:58:59 pba systemd[2288]: Reexecuting.
Sep 30 15:59:00 pba systemd[2288]: Run user-specific NixOS activation was skipped because of an unmet condition check (ConditionUser=!@system).
Sep 30 15:59:00 pba systemd[1]: Stopped target Reactivate sysinit units.
Sep 30 15:59:00 pba systemd[1]: Stopping Reactivate sysinit units...
Sep 30 15:59:00 pba systemd[1]: Reached target Reactivate sysinit units.
Sep 30 15:59:00 pba systemd[1]: Reached target Remote File Systems.
Sep 30 15:59:00 pba systemd[1]: Starting Home Manager environment for wrvsrx...
Sep 30 15:59:00 pba systemd[1]: Starting linger-users.service...
Sep 30 15:59:00 pba systemd[1]: Starting nginx-config-reload.service...
Sep 30 15:59:00 pba systemd[1]: Starting tailscaled-autoconnect.service...
Sep 30 15:59:00 pba tailscaled-autoconnect-start[1419963]: Tailscale is running
Sep 30 15:59:00 pba systemd[1]: Started tailscaled-autoconnect.service.
Sep 30 15:59:00 pba systemd[1]: tailscaled-autoconnect.service: Deactivated successfully.
Sep 30 15:59:00 pba systemd[1]: Import lastlog data into lastlog2 database was skipped because of an unmet condition check (ConditionPathExists=!/var/lib/lastlog/lastlog2.db).
Sep 30 15:59:00 pba systemd[1]: Reached target Local File Systems.
Sep 30 15:59:00 pba systemd[1]: Make TPM PCR Policy was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
Sep 30 15:59:00 pba systemd[1]: linger-users.service: Deactivated successfully.
Sep 30 15:59:00 pba systemd[1]: Finished linger-users.service.
Sep 30 15:59:00 pba systemd[1]: Starting Load Kernel Module efi_pstore...
Sep 30 15:59:00 pba systemd[1]: Starting Create SUID/SGID Wrappers...
Sep 30 15:59:00 pba systemd[1]: Clear Stale Hibernate Storage Info was skipped because of an unmet condition check (ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67).
Sep 30 15:59:00 pba systemd[1]: Rebuild Journal Catalog was skipped because of an unmet condition check (ConditionNeedsUpdate=/var).
Sep 30 15:59:00 pba systemd[1]: Save Transient machine-id to Disk was skipped because of an unmet condition check (ConditionPathIsMountPoint=/etc/machine-id).
Sep 30 15:59:00 pba systemd[1]: Early TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
Sep 30 15:59:00 pba systemd[1]: TPM SRK Setup was skipped because of an unmet condition check (ConditionSecurity=measured-uki).
Sep 30 15:59:00 pba systemd[1]: Update is Completed was skipped because no trigger condition checks were met.
Sep 30 15:59:00 pba hm-activate-wrvsrx[1419960]: Starting Home Manager activation
Sep 30 15:59:00 pba systemd[1]: modprobe@efi_pstore.service: Deactivated successfully.
Sep 30 15:59:00 pba systemd[1]: Finished Load Kernel Module efi_pstore.
Sep 30 15:59:00 pba systemd[1]: Platform Persistent Storage Archival was skipped because of an unmet condition check (ConditionDirectoryNotEmpty=/sys/fs/pstore).
Sep 30 15:59:00 pba nix-daemon[1383]: accepted connection from pid 1419995, user wrvsrx (trusted)
Sep 30 15:59:00 pba nix-daemon[1383]: accepted connection from pid 1420028, user wrvsrx (trusted)
Sep 30 15:59:00 pba hm-activate-wrvsrx[1419960]: Activating checkFilesChanged
Sep 30 15:59:00 pba hm-activate-wrvsrx[1419960]: Activating checkLinkTargets
Sep 30 15:59:00 pba systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
Sep 30 15:59:00 pba systemd[1]: Finished Create SUID/SGID Wrappers.
Sep 30 15:59:00 pba systemd[1]: Reloading Nginx Web Server...
Sep 30 15:59:00 pba nginx[1420099]: nginx: the configuration file /nix/store/48wycd0jbqx4b50kh1ca27p1a1ibl8cv-nginx.conf syntax is ok
Sep 30 15:59:00 pba nginx[1420099]: nginx: configuration file /nix/store/48wycd0jbqx4b50kh1ca27p1a1ibl8cv-nginx.conf test is successful
Sep 30 15:59:00 pba systemd[1]: Reloaded Nginx Web Server.
Sep 30 15:59:00 pba systemd[1]: nginx-config-reload.service: Deactivated successfully.
Sep 30 15:59:00 pba systemd[1]: Finished nginx-config-reload.service.
Sep 30 15:59:00 pba hm-activate-wrvsrx[1419960]: Activating writeBoundary
Sep 30 15:59:00 pba hm-activate-wrvsrx[1419960]: Activating configDolphinTerminal
Sep 30 15:59:00 pba hm-activate-wrvsrx[1419960]: Activating createGpgHomedir
Sep 30 15:59:00 pba hm-activate-wrvsrx[1419960]: Activating linkGeneration
Sep 30 15:59:00 pba hm-activate-wrvsrx[1419960]: Cleaning up orphan links from /home/wrvsrx
Sep 30 15:59:00 pba hm-activate-wrvsrx[1419960]: Creating home file links in /home/wrvsrx
Sep 30 15:59:02 pba dbus-daemon[1733]: [session uid=1000 pid=1733] Reloaded configuration
Sep 30 15:59:02 pba hm-activate-wrvsrx[1419960]: Activating createXdgUserDirectories
Sep 30 15:59:02 pba hm-activate-wrvsrx[1419960]: Activating installPackages
Sep 30 15:59:02 pba hm-activate-wrvsrx[1419960]: Activating dconfSettings
Sep 30 15:59:02 pba hm-activate-wrvsrx[1419960]: Activating importGpgKeys
Sep 30 15:59:02 pba hm-activate-wrvsrx[1419960]: Activating onFilesChange
Sep 30 15:59:02 pba hm-activate-wrvsrx[1419960]: Activating reloadSystemd
Sep 30 15:59:02 pba systemd[1392]: Stopped Syncthing configuration updater.
Sep 30 15:59:02 pba systemd[1392]: Stopping Syncthing - Open Source Continuous File Synchronization...
Sep 30 15:59:02 pba systemd[1392]: Stopped Syncthing - Open Source Continuous File Synchronization.
Sep 30 15:59:02 pba systemd[1392]: Reload requested from client PID 1420674 ('sd-switch')...
Sep 30 15:59:02 pba systemd[1392]: Reloading...
Sep 30 15:59:03 pba systemd[1392]: Reloading finished in 160 ms.
Sep 30 15:59:03 pba systemd[1392]: Starting Syncthing - Open Source Continuous File Synchronization...
Sep 30 15:59:03 pba systemd[1392]: Started Syncthing - Open Source Continuous File Synchronization.
Sep 30 15:59:03 pba hm-activate-wrvsrx[1419960]: Activating stylixLookAndFeel
Sep 30 15:59:03 pba plasma-apply-lookandfeel[1420694]: kf.service.sycoca: Service type not found: "application/x-houdini"
Sep 30 15:59:03 pba hm-activate-wrvsrx[1420722]: /nix/store/v3s5jn1d6g48lkhshkg0jwdrkdvycafj-xrdb-1.2.2/bin/xrdb: Can't open display ''
Sep 30 15:59:03 pba plasma-apply-lookandfeel[1420694]: xcb_connect() failed
Sep 30 15:59:03 pba hm-activate-wrvsrx[1420723]: /nix/store/v3s5jn1d6g48lkhshkg0jwdrkdvycafj-xrdb-1.2.2/bin/xrdb: Can't open display ''
Sep 30 15:59:03 pba plasma-apply-lookandfeel[1420694]: xcb_connect() failed
Sep 30 15:59:03 pba nix-daemon[1383]: accepted connection from pid 1420724, user wrvsrx (trusted)
Sep 30 15:59:03 pba systemd[1]: home-manager-wrvsrx.service: Deactivated successfully.
Sep 30 15:59:03 pba systemd[1]: Finished Home Manager environment for wrvsrx.
Sep 30 15:59:03 pba systemd[1]: home-manager-wrvsrx.service: Consumed 2.919s CPU time, 16M memory peak, 660K written to disk.
Sep 30 15:59:03 pba nixos[1419722]: finished switching to system configuration /nix/store/gpbn4x8clydq8rrfml4mhji5bhgn1x0w-nixos-system-pba-25.11.20250929.8c51b7f
Sep 30 15:59:03 pba systemd[1]: nixos-rebuild-switch-to-configuration.service: Deactivated successfully.
Sep 30 15:59:03 pba systemd[1]: nixos-rebuild-switch-to-configuration.service: Consumed 1.675s CPU time, 22.5M memory peak, 32K read from disk, 1.3M written to disk.
Sep 30 15:59:03 pba sudo[1419719]: pam_unix(sudo:session): session closed for user root
Sep 30 15:59:03 pba sshd-session[1419693]: Close session: user root from 101.6.43.60 port 58940 id 0
Sep 30 15:59:04 pba sshd-session[1419693]: Received disconnect from 101.6.43.60 port 58940:11: disconnected by user
Sep 30 15:59:04 pba sshd-session[1419693]: Disconnected from user root 101.6.43.60 port 58940
Sep 30 15:59:04 pba sshd-session[1419670]: pam_unix(sshd:session): session closed for user root
Sep 30 15:59:04 pba systemd[1]: session-93.scope: Deactivated successfully.
Sep 30 15:59:04 pba systemd-logind[1184]: Session 93 logged out. Waiting for processes to exit.
Sep 30 15:59:04 pba systemd-logind[1184]: Removed session 93.
Sep 30 15:59:14 pba systemd[1]: Stopping User Manager for UID 0...
Sep 30 15:59:14 pba systemd[1419681]: Activating special unit Exit the Session...
Sep 30 15:59:14 pba systemd[1419681]: Stopped target Main User Target.
Sep 30 15:59:14 pba systemd[1419681]: Stopping D-Bus User Message Bus...
Sep 30 15:59:14 pba systemd[1419681]: Stopped D-Bus User Message Bus.
Sep 30 15:59:14 pba systemd[1419681]: Removed slice User Core Session Slice.
Sep 30 15:59:14 pba systemd[1419681]: Stopped target Basic System.
Sep 30 15:59:14 pba systemd[1419681]: Stopped target Paths.
Sep 30 15:59:14 pba systemd[1419681]: Stopped target Sockets.
Sep 30 15:59:14 pba systemd[1419681]: Stopped target Timers.
Sep 30 15:59:14 pba systemd[1419681]: Stopped Daily Cleanup of User's Temporary Directories.
Sep 30 15:59:14 pba systemd[1419681]: Closed D-Bus User Message Bus Socket.
Sep 30 15:59:14 pba systemd[1419681]: Closed GnuPG cryptographic agent and passphrase cache (restricted).
Sep 30 15:59:14 pba systemd[1419681]: Closed GnuPG cryptographic agent (ssh-agent emulation).
Sep 30 15:59:14 pba systemd[1419681]: Closed GnuPG cryptographic agent and passphrase cache.
Sep 30 15:59:14 pba systemd[1419681]: Closed Speech Dispatcher Socket.
Sep 30 15:59:14 pba systemd[1419681]: Stopped Create User Files and Directories.
Sep 30 15:59:14 pba systemd[1419681]: Removed slice User Application Slice.
Sep 30 15:59:14 pba systemd[1419681]: Reached target Shutdown.
Sep 30 15:59:14 pba systemd[1419681]: Finished Exit the Session.
Sep 30 15:59:14 pba systemd[1419681]: Reached target Exit the Session.
Sep 30 15:59:14 pba (sd-pam)[1419683]: pam_unix(systemd-user:session): session closed for user root
Sep 30 15:59:14 pba systemd-logind[1184]: Removed session 94.
Sep 30 15:59:14 pba systemd[1]: user@0.service: Deactivated successfully.
Sep 30 15:59:14 pba systemd[1]: Stopped User Manager for UID 0.
Sep 30 15:59:14 pba systemd[1]: Stopping User Runtime Directory /run/user/0...
Sep 30 15:59:14 pba systemd[1]: run-user-0.mount: Deactivated successfully.
Sep 30 15:59:14 pba systemd[1]: user-runtime-dir@0.service: Deactivated successfully.
Sep 30 15:59:14 pba systemd[1]: Stopped User Runtime Directory /run/user/0.
Sep 30 16:00:00 pba sesinetd-start[1306]: [2025-09-30 15:59:59] [INFO] [Licensing - Manager] - Peak usage interval ended. Flushing information to log.
Sep 30 16:00:03 pba systemd[1]: Starting Logrotate Service...
Sep 30 16:00:04 pba systemd[1]: logrotate.service: Deactivated successfully.
Sep 30 16:00:04 pba systemd[1]: Finished Logrotate Service.
Sep 30 16:00:31 pba atuin[1517]: Uploading 13 records to 01987a62111a7161be84482a4b55aca8/history
```

@beviu It does contain more than one `Reexecuting`.
