From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: 1.54.1 -> 1.54.3
Date: Mon, 15 Dec 2025 14:59:01 +0000
Message-ID: <470299.c3656103477@nixpkgs.nixlore.dev>
In-Reply-To: <470299@nixpkgs.nixlore.dev>
References: <470299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470299#issuecomment-3656103477
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can see here, this commit broke a lot of packages, previous 88b3c15 was good
```
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/88b3c158c151e06b34b978b59eb8196df370ef83?narHash=sha256-KjeLijgJB7BoHlJbjRKleu%2BO/oRncc0yXE/3V9Z0zz8%3D' (2025-12-15)
  → 'github:NixOS/nixpkgs/c14013a13d0947d067c5a29297a6146d2ac6e9c0?narHash=sha256-iv5rHSopkSML5qr7aIKz9bqSZYpuFyMPxmQrT3Lez40%3D' (2025-12-15)
building the system configuration...
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."a7".config.system.build.toplevel', '-v', '--max-jobs', '1', '--keep-going', '--keep-failed'], kwargs={'stdout': -1}, extra_env=None
warning: Git tree '/home/spiage/repos/spiage/nixos-config' is dirty
these 53 derivations will be built:
  /nix/store/nkfljicb26b3jsm21d24zrrvp39xd42d-python3.13-python-dbusmock-0.36.0.drv
  /nix/store/c61p4l1m2v3kvp1w5abn329c2krim2bg-python3-3.13.9-env.drv
  /nix/store/w2frjdirxa3z4nf431vnqwpf5i88sngm-libei-1.5.0.drv
  /nix/store/sfypa3qvh2lcb74paiyq6lvsa01kndnz-xwayland-24.1.9.drv
  /nix/store/imp7af5k4p3h02cgvxpm4338p8031qpx-kwin-6.5.4.drv
  /nix/store/fv9kjbs4bxdqj8vf077gshsg6q2dy0g9-security-wrapper-kwin_wayland-x86_64-unknown-linux-musl.drv
  /nix/store/vfhnwlp1yix77ca078f45fk6ivyiknjq-unit-script-suid-sgid-wrappers-start.drv
  /nix/store/0kis9kcyfq23zsd3vlr795r7chrf0rlx-unit-suid-sgid-wrappers.service.drv
  /nix/store/1fdrg1kais0ypp1f47rg1lzpm54xm02q-python3-3.13.9-env.drv
  /nix/store/0nfh4zs29kijg5x810k0h83wnb57an0d-upower-1.90.10.drv
  /nix/store/dfrs0lv3vx4kpfc0gsxnljwp7bhnv9i2-python3-3.13.9-env.drv
  /nix/store/7rc0x3wr34i1p4kaf6i9abvyh325aybs-xdg-desktop-portal-1.20.3.drv
  /nix/store/3sc81hxm1rxz14w1y33jw67nw3rfsbry-python3-3.13.9-env.drv
  /nix/store/mps82683m31gzacns697sqipysq4rchg-power-profiles-daemon-0.30.drv
  /nix/store/psw2gyc99b5vhfl6965wfgn5zywcpzf8-plasma-workspace-6.5.4.drv
  /nix/store/mr9j17hhfm4bwaswzzam7fq9ps0msnxj-xdg-desktop-portal-kde-6.5.4.drv
  /nix/store/i7864skpdmp71bxbfia4czv74zcywmc6-powerdevil-6.5.4.drv
  /nix/store/7hdknmzwdyqc13q2v2q824h52vkh5r6n-plasma-desktop-6.5.4.drv
  /nix/store/393ai7635sr4jz81d6923dvnbqkgcrkp-kdeplasma-addons-6.5.4.drv
  /nix/store/bavs27f2lard5p7gi42j4pw18349y4pp-plasma-pa-6.5.4.drv
  /nix/store/ng9y2miq3lg96nh2f9b2azfs9f53x4qa-xwayland-24.1.9.drv
  /nix/store/92dxjlnsi6a6fzw844098igpbpyljv1z-gnome-settings-daemon-49.1.drv
  /nix/store/zs88qp8n8jhy9q2pwgs37dqcy4hyrsk1-gnome-settings-daemon-49.1-gsettings-schemas.drv
  /nix/store/p3cn81kjya6namyb5vkrfprbfg8php9m-xdg-desktop-portal-gtk-1.15.3.drv
  /nix/store/rrsj744h9n2g0rjzn2yg6i5h8mcj5pkf-kinfocenter-6.5.4.drv
  /nix/store/v55qmlxa1pk4i9nrc00fgz9nln3j3i20-kwin-x11-6.5.4.drv
  /nix/store/z26r1c1lxkx0hl39x8mhjbrjg9n0744d-plasma-browser-integration-6.5.4.drv
  /nix/store/nb7vjnbsmdj8r6lgnkd16aicsgkx6313-system-path.drv
  /nix/store/0wx5xff6pxfm7698mjcv24zqksjnqg5n-dbus-1.drv
  /nix/store/2b7yq2qzgfzhawlag77w0w0vplx8imj8-X-Restart-Triggers-polkit.drv
  /nix/store/30xzs5pipqydhvj7xnrz3zdhh0dff1c2-system-generators.drv
  /nix/store/4mcgy08db7b4g2kjsqzi92hlvkbiszf7-desktops.drv
  /nix/store/lmik0fay244bchmkq4xnncd80b1cmm6q-ensure-all-wrappers-paths-exist.drv
  /nix/store/g0wrylrj5apnvmsi8a5m8m0hyf4rkzb8-set-environment.drv
  /nix/store/95sz81p6bdc8pgmy7qphz1pgn77nfyjj-etc-profile.drv
  /nix/store/al5p38kv25zzm1ha91yxxpqkbghf8nxh-udev-rules.drv
  /nix/store/cjq1zw7p6jmmmfvb03bh5gmy1ggjl9yl-hwdb.bin.drv
  /nix/store/l4yajq985k230ymgz92dn4gsfkn32ja1-X-Restart-Triggers-dbus.drv
  /nix/store/zgjnw6ck3nm3khjw63m4grl61qhxv60r-unit-dbus.service.drv
  /nix/store/gfj83v8m6j4raav82qh2g72p3d79dkg5-user-units.drv
  /nix/store/gvygrnfd3pajyxzvnrfs8sni0gyz4d9y-sddm.conf.drv
  /nix/store/kncr16am4xvj75rklsxmv3hs0v0smslg-user-generators.drv
  /nix/store/r920asa5amhmi7kc43677fz6i3k9i286-system-shutdown.drv
  /nix/store/s6619hrh97n1q2y6nsch8xkawrl84dlb-etc-zshenv.drv
  /nix/store/wv66ijv5fkl3h81nwc8jx1ihyd9jcm09-etc-pam-environment.drv
  /nix/store/kxyd4y1pvckfsfka6dzab1r83540s3hb-unit-accounts-daemon.service.drv
  /nix/store/qh67iclj22g62xrgc0wivl1r1ik54bhw-unit-dbus.service.drv
  /nix/store/kz24ik8z0yn8f4m2g3acm2r85dzd3gla-X-Restart-Triggers-systemd-udevd.drv
  /nix/store/rxkp8fcimjswxkd3v1048w003v6y7mqq-unit-systemd-udevd.service.drv
  /nix/store/slzayyhiwmzs8fl0cf26dcx5n6rgqfz1-unit-polkit.service.drv
  /nix/store/yp9ll5q504ilssxizlcf0fjny5dcrkdm-system-units.drv
  /nix/store/mjnj0vrxxvnbc7m7h7wvrlxbb58jmvg6-etc.drv
  /nix/store/90jyqkxjx7ycfzqbyim871vnq7nwqizj-nixos-system-a7-26.05.20251215.c14013a.drv
building '/nix/store/nkfljicb26b3jsm21d24zrrvp39xd42d-python3.13-python-dbusmock-0.36.0.drv'...
note: keeping build directory '/nix/var/nix/builds/nix-9987-1492294331/build'
error: Cannot build '/nix/store/nkfljicb26b3jsm21d24zrrvp39xd42d-python3.13-python-dbusmock-0.36.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/24p27qja3zbnf7pl1pb6n57f3ljfmx57-python3.13-python-dbusmock-0.36.0-dist
         /nix/store/mygl54bvvp76ahcb7xd6h2f1cqy6zf8p-python3.13-python-dbusmock-0.36.0
       Last 25 log lines:
       >         self.dbusmock.SetGlobalConnectionState(NMState.NM_STATE_CONNECTING)
       >         self.assertRegex(self.read_general(), r"connecting.*\sfull")
       >
       >         self.dbusmock.SetGlobalConnectionState(NMState.NM_STATE_DISCONNECTING)
       >         self.assertRegex(self.read_general(), r"disconnecting.*\sfull")
       >
       >         self.dbusmock.SetGlobalConnectionState(NMState.NM_STATE_DISCONNECTED)
       >         self.assertRegex(self.read_general(), r"disconnected.*\sfull")
       >
       >         self.dbusmock.SetGlobalConnectionState(NMState.NM_STATE_ASLEEP)
       > >       self.assertRegex(self.read_general(), r"asleep.*\sfull")
       > E       AssertionError: Regex didn't match: 'asleep.*\\sfull' not found in 'STATE        CONNECTIVITY  WIFI-HW  WIFI     WWAN-HW  WWAN      METERED \nnetwork off  full          missing  enabled  missing  disabled  unknown \n'
       >
       > tests/test_networkmanager.py:280: AssertionError
       > ----------------------------- Captured stderr call -----------------------------
       > Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
       > Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
       > Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
       > Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
       > Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
       > Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
       > Warning: nmcli (1.54.3) and NetworkManager (0.9.6.0) versions don't match. Restarting NetworkManager is advised.
       > =========================== short test summary info ============================
       > FAILED tests/test_networkmanager.py::TestNetworkManager::test_global_state - AssertionError: Regex didn't match: 'asleep.*\\sfull' not found in 'STATE  ...
       > =========== 1 failed, 141 passed, 56 skipped, 3 deselected in 36.09s ===========
       For full logs, run:
         nix log /nix/store/nkfljicb26b3jsm21d24zrrvp39xd42d-python3.13-python-dbusmock-0.36.0.drv
error: Cannot build '/nix/store/1fdrg1kais0ypp1f47rg1lzpm54xm02q-python3-3.13.9-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gcy43fahwbff1haflwl1ang339g3q2kw-python3-3.13.9-env
error: Cannot build '/nix/store/3sc81hxm1rxz14w1y33jw67nw3rfsbry-python3-3.13.9-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gjkrsdl0r1fpnx0hwkx98rq7jhlysgp3-python3-3.13.9-env
error: Cannot build '/nix/store/c61p4l1m2v3kvp1w5abn329c2krim2bg-python3-3.13.9-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nfl7xmxniim9dix84vnfdc8a0bzrgmfd-python3-3.13.9-env
error: Cannot build '/nix/store/dfrs0lv3vx4kpfc0gsxnljwp7bhnv9i2-python3-3.13.9-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i2hnn31b3ncn5nc26bk9hk24li175c1c-python3-3.13.9-env
error: Cannot build '/nix/store/w2frjdirxa3z4nf431vnqwpf5i88sngm-libei-1.5.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/aqk93z0ym02gpl2zj1n726dzc1ml3b05-libei-1.5.0
error: Cannot build '/nix/store/0nfh4zs29kijg5x810k0h83wnb57an0d-upower-1.90.10.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/dvfy5p78y0fc2z7364iizll29vnwjv26-upower-1.90.10-installedTests
         /nix/store/i2fnb6drf815gdbpvkjba2bcyhfgw83s-upower-1.90.10
         /nix/store/k6yxypa2wpw2mqj1ma7776j8283wdnlj-upower-1.90.10-devdoc
         /nix/store/xvf50msnv8hlihp6k7z0z2jnc6wini1w-upower-1.90.10-dev
error: Cannot build '/nix/store/0nfh4zs29kijg5x810k0h83wnb57an0d-upower-1.90.10.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/dvfy5p78y0fc2z7364iizll29vnwjv26-upower-1.90.10-installedTests
         /nix/store/i2fnb6drf815gdbpvkjba2bcyhfgw83s-upower-1.90.10
         /nix/store/k6yxypa2wpw2mqj1ma7776j8283wdnlj-upower-1.90.10-devdoc
         /nix/store/xvf50msnv8hlihp6k7z0z2jnc6wini1w-upower-1.90.10-dev
error: Cannot build '/nix/store/7rc0x3wr34i1p4kaf6i9abvyh325aybs-xdg-desktop-portal-1.20.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/791cn0bjx9gq6sh2ivsla2b9hxa26f14-xdg-desktop-portal-1.20.3-installedTests
         /nix/store/glk7vkqrm9jacq130vpc8ssv5qmc3aak-xdg-desktop-portal-1.20.3-debug
         /nix/store/rqhl7mfv75kh48db1dvqyd4x2w20qw9k-xdg-desktop-portal-1.20.3
error: Cannot build '/nix/store/92dxjlnsi6a6fzw844098igpbpyljv1z-gnome-settings-daemon-49.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1cf89gw8vs7rwpk6cbghm8pi56vvrcc2-gnome-settings-daemon-49.1
error: Cannot build '/nix/store/mps82683m31gzacns697sqipysq4rchg-power-profiles-daemon-0.30.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/23ndb6crhx26a5hvcv0hw2j0iq7fd5d0-power-profiles-daemon-0.30-devdoc
         /nix/store/az7d4kwpqqg5jbh5ccl4smfanfamqr94-power-profiles-daemon-0.30
error: Cannot build '/nix/store/ng9y2miq3lg96nh2f9b2azfs9f53x4qa-xwayland-24.1.9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jmpb8bf6wcnzz4bgc644w6vlz4s9vf4s-xwayland-24.1.9
error: Cannot build '/nix/store/sfypa3qvh2lcb74paiyq6lvsa01kndnz-xwayland-24.1.9.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fhsxm4dj11488qj850g2yf9x2y29w8vm-xwayland-24.1.9
error: Cannot build '/nix/store/zs88qp8n8jhy9q2pwgs37dqcy4hyrsk1-gnome-settings-daemon-49.1-gsettings-schemas.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c0cd7225j87cx0szhizcvnb55j5knfvj-gnome-settings-daemon-49.1-gsettings-schemas
error: Cannot build '/nix/store/cjq1zw7p6jmmmfvb03bh5gmy1ggjl9yl-hwdb.bin.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/z3rgc49980c7xh9k1xfjimd9lxv21svm-hwdb.bin
error: Cannot build '/nix/store/imp7af5k4p3h02cgvxpm4338p8031qpx-kwin-6.5.4.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/c421f40726yfl1gkfib9pyv98k3xscfc-kwin-6.5.4-devtools
         /nix/store/g2fbrpmwzsb1l9ff17nny5lfnpvnyanb-kwin-6.5.4-debug
         /nix/store/hy8z9s1x4x9hiyxqhw8xcvjgqdb8d3cm-kwin-6.5.4
         /nix/store/vhy8gzzg1d77gx01hs17myj59srpmc3r-kwin-6.5.4-dev
error: Cannot build '/nix/store/imp7af5k4p3h02cgvxpm4338p8031qpx-kwin-6.5.4.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/c421f40726yfl1gkfib9pyv98k3xscfc-kwin-6.5.4-devtools
         /nix/store/g2fbrpmwzsb1l9ff17nny5lfnpvnyanb-kwin-6.5.4-debug
         /nix/store/hy8z9s1x4x9hiyxqhw8xcvjgqdb8d3cm-kwin-6.5.4
         /nix/store/vhy8gzzg1d77gx01hs17myj59srpmc3r-kwin-6.5.4-dev
error: Cannot build '/nix/store/al5p38kv25zzm1ha91yxxpqkbghf8nxh-udev-rules.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/ml709c8lrcbrsdxc5i9pnjm7is1qz5cq-udev-rules
error: Cannot build '/nix/store/kz24ik8z0yn8f4m2g3acm2r85dzd3gla-X-Restart-Triggers-systemd-udevd.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/pyff8zs38ajjb46nd2h4ifdhfal16rm2-X-Restart-Triggers-systemd-udevd
error: Cannot build '/nix/store/lmik0fay244bchmkq4xnncd80b1cmm6q-ensure-all-wrappers-paths-exist.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wnps6dc8159k72gl6jmf5qrm6bv1lcn9-ensure-all-wrappers-paths-exist
error: Cannot build '/nix/store/psw2gyc99b5vhfl6965wfgn5zywcpzf8-plasma-workspace-6.5.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0qvz1bqhj6k1ghcm5a2hh5k7v8mw6p69-plasma-workspace-6.5.4
         /nix/store/27glv7gx9dk1n83hwmsg19wd2664jjfs-plasma-workspace-6.5.4-dev
         /nix/store/ap0d9yifa0p2yxhkx7fscjwyxmv5l6y3-plasma-workspace-6.5.4-devtools
         /nix/store/mkira14jk0hdv4582lhgzd3a03yqrq3g-plasma-workspace-6.5.4-debug
error: Cannot build '/nix/store/psw2gyc99b5vhfl6965wfgn5zywcpzf8-plasma-workspace-6.5.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0qvz1bqhj6k1ghcm5a2hh5k7v8mw6p69-plasma-workspace-6.5.4
         /nix/store/27glv7gx9dk1n83hwmsg19wd2664jjfs-plasma-workspace-6.5.4-dev
         /nix/store/ap0d9yifa0p2yxhkx7fscjwyxmv5l6y3-plasma-workspace-6.5.4-devtools
         /nix/store/mkira14jk0hdv4582lhgzd3a03yqrq3g-plasma-workspace-6.5.4-debug
error: Cannot build '/nix/store/fv9kjbs4bxdqj8vf077gshsg6q2dy0g9-security-wrapper-kwin_wayland-x86_64-unknown-linux-musl.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cva5a2xn60dbs694x4hqq55j69pwszz5-security-wrapper-kwin_wayland-x86_64-unknown-linux-musl
error: Cannot build '/nix/store/p3cn81kjya6namyb5vkrfprbfg8php9m-xdg-desktop-portal-gtk-1.15.3.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/pf9lffrcyqzb73jv2ihm7r6sysd4lidm-xdg-desktop-portal-gtk-1.15.3
error: Cannot build '/nix/store/4mcgy08db7b4g2kjsqzi92hlvkbiszf7-desktops.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yg9nl12d74889yzmsg6zv3qxbsphn7h2-desktops
error: Cannot build '/nix/store/v55qmlxa1pk4i9nrc00fgz9nln3j3i20-kwin-x11-6.5.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1vys23mngivw70x2j4yjrpl6spni2kyi-kwin-x11-6.5.4-debug
         /nix/store/7s9b2bslqvvgjki9vlli5qirlbyii8z3-kwin-x11-6.5.4-dev
         /nix/store/qdv7xnr20956a2s07lfjillh5db5za4r-kwin-x11-6.5.4
         /nix/store/ri9jda3g94z29gfnca91y1m87vhnzrf9-kwin-x11-6.5.4-devtools
error: Cannot build '/nix/store/z26r1c1lxkx0hl39x8mhjbrjg9n0744d-plasma-browser-integration-6.5.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4gzc86war05dj91gjv4bmar61m3n6rxa-plasma-browser-integration-6.5.4-debug
         /nix/store/7q61azhir6l1ga5cqqmmvzqzffyhyi6a-plasma-browser-integration-6.5.4
         /nix/store/brd6i39b2nrr95ygnl1asja22fb14nb3-plasma-browser-integration-6.5.4-dev
         /nix/store/vippin9b6djzbbg86miw10pxv2m3zajq-plasma-browser-integration-6.5.4-devtools
error: Cannot build '/nix/store/bavs27f2lard5p7gi42j4pw18349y4pp-plasma-pa-6.5.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dh76y7fffpxkws17vrn78lrf698cy5n8-plasma-pa-6.5.4
         /nix/store/hiwkql3vc5niw7qxw58adzq5f034kq0q-plasma-pa-6.5.4-debug
         /nix/store/ncfwcp2d52x0z0k83qjnqyzjc3ng0xln-plasma-pa-6.5.4-dev
         /nix/store/sf1p496kh2m8gapkn4irqzbl8fs8xyvp-plasma-pa-6.5.4-devtools
error: Cannot build '/nix/store/i7864skpdmp71bxbfia4czv74zcywmc6-powerdevil-6.5.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i3inalrry7f8kkk4rabq44hzjnrwxhn9-powerdevil-6.5.4-dev
         /nix/store/ixiccnlr5d10m5pfbb5jk7kz3ssbnxs3-powerdevil-6.5.4-devtools
         /nix/store/jkzwxdlwxpjg6n575582ip088khqdc0s-powerdevil-6.5.4
         /nix/store/k0f61k05kajz53p939b4cp7p8y3nzdfr-powerdevil-6.5.4-debug
error: Cannot build '/nix/store/i7864skpdmp71bxbfia4czv74zcywmc6-powerdevil-6.5.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i3inalrry7f8kkk4rabq44hzjnrwxhn9-powerdevil-6.5.4-dev
         /nix/store/ixiccnlr5d10m5pfbb5jk7kz3ssbnxs3-powerdevil-6.5.4-devtools
         /nix/store/jkzwxdlwxpjg6n575582ip088khqdc0s-powerdevil-6.5.4
         /nix/store/k0f61k05kajz53p939b4cp7p8y3nzdfr-powerdevil-6.5.4-debug
error: Cannot build '/nix/store/vfhnwlp1yix77ca078f45fk6ivyiknjq-unit-script-suid-sgid-wrappers-start.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6vfh7y0pjwy8x8gdq9v0zjylibwk1igv-unit-script-suid-sgid-wrappers-start
error: Cannot build '/nix/store/rxkp8fcimjswxkd3v1048w003v6y7mqq-unit-systemd-udevd.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7cv3ficg0dg55f1sawkysqxhskbaqkjy-unit-systemd-udevd.service
error: Cannot build '/nix/store/mr9j17hhfm4bwaswzzam7fq9ps0msnxj-xdg-desktop-portal-kde-6.5.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5l6xp1lwf54nr82kdnw9j4jppi30bk3n-xdg-desktop-portal-kde-6.5.4
         /nix/store/94qnxcbzvlcn6g4sv605fnkblk5sg4gj-xdg-desktop-portal-kde-6.5.4-dev
         /nix/store/987zzzqil1rfwc9jaadpv32qlzjaph02-xdg-desktop-portal-kde-6.5.4-debug
         /nix/store/f08mssqqshzk8n1669vjqy375m143q8p-xdg-desktop-portal-kde-6.5.4-devtools
error: Cannot build '/nix/store/mr9j17hhfm4bwaswzzam7fq9ps0msnxj-xdg-desktop-portal-kde-6.5.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5l6xp1lwf54nr82kdnw9j4jppi30bk3n-xdg-desktop-portal-kde-6.5.4
         /nix/store/94qnxcbzvlcn6g4sv605fnkblk5sg4gj-xdg-desktop-portal-kde-6.5.4-dev
         /nix/store/987zzzqil1rfwc9jaadpv32qlzjaph02-xdg-desktop-portal-kde-6.5.4-debug
         /nix/store/f08mssqqshzk8n1669vjqy375m143q8p-xdg-desktop-portal-kde-6.5.4-devtools
error: Cannot build '/nix/store/wv66ijv5fkl3h81nwc8jx1ihyd9jcm09-etc-pam-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ygpz83pk8564lfsljbv13q69wcqx1fn0-etc-pam-environment
error: Cannot build '/nix/store/rrsj744h9n2g0rjzn2yg6i5h8mcj5pkf-kinfocenter-6.5.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0k5s2mwmkjgcw41l4ywywbviq2wkj6z3-kinfocenter-6.5.4-dev
         /nix/store/8r998gw5jn0apq286aw1bwy4j61szj09-kinfocenter-6.5.4
         /nix/store/c68q2qya52l32b8fmsr3kislgpaq9ngs-kinfocenter-6.5.4-debug
         /nix/store/zzxgz2qh0rfkxij7y6vzi3grxzlnf7vj-kinfocenter-6.5.4-devtools
error: Cannot build '/nix/store/7hdknmzwdyqc13q2v2q824h52vkh5r6n-plasma-desktop-6.5.4.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/1nwxsv46p4ng8nb56vhc8018ippack60-plasma-desktop-6.5.4-debug
         /nix/store/i7rybyfg9bfbgabyfjl17b66xwjan3m4-plasma-desktop-6.5.4-devtools
         /nix/store/j8n4l9mch57mhy84mcl53cj4m7mg0w8i-plasma-desktop-6.5.4-dev
         /nix/store/w8lvwsq3blw36qrmlcs8j3y743zk613r-plasma-desktop-6.5.4
error: Cannot build '/nix/store/7hdknmzwdyqc13q2v2q824h52vkh5r6n-plasma-desktop-6.5.4.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/1nwxsv46p4ng8nb56vhc8018ippack60-plasma-desktop-6.5.4-debug
         /nix/store/i7rybyfg9bfbgabyfjl17b66xwjan3m4-plasma-desktop-6.5.4-devtools
         /nix/store/j8n4l9mch57mhy84mcl53cj4m7mg0w8i-plasma-desktop-6.5.4-dev
         /nix/store/w8lvwsq3blw36qrmlcs8j3y743zk613r-plasma-desktop-6.5.4
error: Cannot build '/nix/store/gvygrnfd3pajyxzvnrfs8sni0gyz4d9y-sddm.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5qm9jcq78y7fhlazcsv0w68c7qbsbiws-sddm.conf
error: Cannot build '/nix/store/g0wrylrj5apnvmsi8a5m8m0hyf4rkzb8-set-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/fhx2ia3jckijf08gv74ndapk1wqg4cv9-set-environment
error: Cannot build '/nix/store/30xzs5pipqydhvj7xnrz3zdhh0dff1c2-system-generators.drv'.
       Reason: 5 dependencies failed.
       Output paths:
         /nix/store/msd39prx1q474dvwxc8wrk3db0yajlfk-system-generators
error: Cannot build '/nix/store/r920asa5amhmi7kc43677fz6i3k9i286-system-shutdown.drv'.
       Reason: 5 dependencies failed.
       Output paths:
         /nix/store/k0rra3p9m2wgvn61403rd2jns0jpdyxk-system-shutdown
error: Cannot build '/nix/store/0kis9kcyfq23zsd3vlr795r7chrf0rlx-unit-suid-sgid-wrappers.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bdr73gyyd9bip9sqjb5ma3xazpg7aqi5-unit-suid-sgid-wrappers.service
error: Cannot build '/nix/store/kncr16am4xvj75rklsxmv3hs0v0smslg-user-generators.drv'.
       Reason: 5 dependencies failed.
       Output paths:
         /nix/store/dhrpn2dl6ngz7mav45w1rhs8mqm6ivf0-user-generators
error: Cannot build '/nix/store/95sz81p6bdc8pgmy7qphz1pgn77nfyjj-etc-profile.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c99qpvdvyy0gpzz8kcrrs58yid3xwmbw-etc-profile
error: Cannot build '/nix/store/s6619hrh97n1q2y6nsch8xkawrl84dlb-etc-zshenv.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7bldahvvdzibi60hdmg5mkr9x7vlkq2w-etc-zshenv
error: Cannot build '/nix/store/393ai7635sr4jz81d6923dvnbqkgcrkp-kdeplasma-addons-6.5.4.drv'.
       Reason: 2 dependencies failed.
       Output paths:
         /nix/store/aak175l0dxfnmgsnnhrzkrqz9srl0ksv-kdeplasma-addons-6.5.4-dev
         /nix/store/dc7rzzqz3bslr0g7qq0zs8ag98ipna8b-kdeplasma-addons-6.5.4-debug
         /nix/store/jlvi5m8b5563h2q9fci4wrp4jdzj13xn-kdeplasma-addons-6.5.4-devtools
         /nix/store/p9bwj5qzwp4vrf6n2gx7pvm55r9b0hk2-kdeplasma-addons-6.5.4
error: Cannot build '/nix/store/nb7vjnbsmdj8r6lgnkd16aicsgkx6313-system-path.drv'.
       Reason: 15 dependencies failed.
       Output paths:
         /nix/store/2y90g3kz6n5vpba4xj7xhsil63jfm27d-system-path
error: Cannot build '/nix/store/2b7yq2qzgfzhawlag77w0w0vplx8imj8-X-Restart-Triggers-polkit.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6h0x7yw26kw28l3p28956g4ppw10sldi-X-Restart-Triggers-polkit
error: Cannot build '/nix/store/0wx5xff6pxfm7698mjcv24zqksjnqg5n-dbus-1.drv'.
       Reason: 6 dependencies failed.
       Output paths:
         /nix/store/ghrrr2hwbnh7ldqqkb2m0m3lhjri684k-dbus-1
error: Cannot build '/nix/store/kxyd4y1pvckfsfka6dzab1r83540s3hb-unit-accounts-daemon.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a51bilfsp2f8gwvwfif7jvgmg0yb0xjb-unit-accounts-daemon.service
error: Cannot build '/nix/store/l4yajq985k230ymgz92dn4gsfkn32ja1-X-Restart-Triggers-dbus.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1l30687v5qxc664y3yc1v0fmggcpf6gy-X-Restart-Triggers-dbus
error: Cannot build '/nix/store/slzayyhiwmzs8fl0cf26dcx5n6rgqfz1-unit-polkit.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2h0ni5ky5dvny7jccmrh85wbd8qzd390-unit-polkit.service
error: Cannot build '/nix/store/qh67iclj22g62xrgc0wivl1r1ik54bhw-unit-dbus.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/iaryi1kcknsd5x8vzd5h2cbnzycl7950-unit-dbus.service
error: Cannot build '/nix/store/zgjnw6ck3nm3khjw63m4grl61qhxv60r-unit-dbus.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ljlh1b0lbqlz9zfl036f5kgcsfypiz3x-unit-dbus.service
error: Cannot build '/nix/store/yp9ll5q504ilssxizlcf0fjny5dcrkdm-system-units.drv'.
       Reason: 10 dependencies failed.
       Output paths:
         /nix/store/jzv83xi46wpy354qf1ip8zmkh2ic7nbp-system-units
error: Cannot build '/nix/store/gfj83v8m6j4raav82qh2g72p3d79dkg5-user-units.drv'.
       Reason: 6 dependencies failed.
       Output paths:
         /nix/store/j09x4gv5ii67lwgyi063ad53zvwh2vdz-user-units
error: Cannot build '/nix/store/mjnj0vrxxvnbc7m7h7wvrlxbb58jmvg6-etc.drv'.
       Reason: 14 dependencies failed.
       Output paths:
         /nix/store/85jznj2b8kb2pw1hwpxips6bfdsrwwcv-etc
error: Cannot build '/nix/store/90jyqkxjx7ycfzqbyim871vnq7nwqizj-nixos-system-a7-26.05.20251215.c14013a.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/48i63cngcrd368cpn3qvdi70yksrndq6-nixos-system-a7-26.05.20251215.c14013a
Traceback (most recent call last):
  File "/nix/store/9dbn8j5rbcri8i62ig09lwrlj5zwgsqz-nixos-rebuild-ng-26.05/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 352, in main
    execute(sys.argv)
    ~~~~~~~^^^^^^^^^^
  File "/nix/store/9dbn8j5rbcri8i62ig09lwrlj5zwgsqz-nixos-rebuild-ng-26.05/lib/python3.13/site-packages/nixos_rebuild/__init__.py", line 315, in execute
    services.build_and_activate_system(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        action=action,
        ^^^^^^^^^^^^^^
    ...<6 lines>...
        grouped_nix_args=grouped_nix_args,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/9dbn8j5rbcri8i62ig09lwrlj5zwgsqz-nixos-rebuild-ng-26.05/lib/python3.13/site-packages/nixos_rebuild/services.py", line 301, in build_and_activate_system
    path_to_config = _build_system(
        attr=attr,
    ...<5 lines>...
        grouped_nix_args=grouped_nix_args,
    )
  File "/nix/store/9dbn8j5rbcri8i62ig09lwrlj5zwgsqz-nixos-rebuild-ng-26.05/lib/python3.13/site-packages/nixos_rebuild/services.py", line 173, in _build_system
    path_to_config = nix.build_flake(
        attr,
    ...<2 lines>...
        | grouped_nix_args.flake_build_flags,
    )
  File "/nix/store/9dbn8j5rbcri8i62ig09lwrlj5zwgsqz-nixos-rebuild-ng-26.05/lib/python3.13/site-packages/nixos_rebuild/nix.py", line 87, in build_flake
    r = run_wrapper(run_args, stdout=PIPE)
  File "/nix/store/9dbn8j5rbcri8i62ig09lwrlj5zwgsqz-nixos-rebuild-ng-26.05/lib/python3.13/site-packages/nixos_rebuild/process.py", line 155, in run_wrapper
    r = subprocess.run(
        run_args,
    ...<7 lines>...
        **kwargs,
    )
  File "/nix/store/3lll9y925zz9393sa59h653xik66srjb-python3-3.13.9/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."a7".config.system.build.toplevel', '-v', '--max-jobs', '1', '--keep-going', '--keep-failed']' returned non-zero exit status 1.
```
