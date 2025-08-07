From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: depends on insecure libsoup_2_4
Date: Thu, 07 Aug 2025 10:06:20 +0000
Message-ID: <429268.c3163409649@nixpkgs.nixlore.dev>
In-Reply-To: <429268@nixpkgs.nixlore.dev>
References: <429268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429268#issuecomment-3163409649
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw this affect `cinny-desktop` too

```bash
nix-store --query --referrers-closure /nix/store/1n0k19risn6zai2prx9q2ccikgdimasj-libsoup-2.74.3

/nix/store/1n0k19risn6zai2prx9q2ccikgdimasj-libsoup-2.74.3
/nix/store/vn1a010wghs74rk2d061dl9fxd46dibd-webkitgtk-2.48.3+abi=4.0
/nix/store/jlmxzjwasgwnxr69bj5gr98k8zfhdrv1-cinny-desktop-4.8.1
/nix/store/6pq287sj571hqp17mx0q92ndz5ahj91p-osm-gps-map-1.2.0
/nix/store/lik8hdi8p2gc02kq9v379nhq5lmy5554-darktable-5.2.0
/nix/store/d0g6v44h8d167kk8xqyr3bhvpq9lwyp6-system-path
/nix/store/9lbw20yf2yr7nx6a15szwddhyskawcym-dbus-1
/nix/store/7yy72zwvxb3v1achzl8qhl7m7vk7vci6-X-Restart-Triggers-dbus
/nix/store/1ldfimbidpvzmznlz5s1k94qi5qzyyz8-unit-dbus.service
/nix/store/rwf06mfbf9zrpjv38cwbhylm813gpy1h-cinny-desktop-4.8.1
/nix/store/fwkq5gn91gl02r7389p9b2pxida8afd3-system-path
/nix/store/f0h54b4p2jsfkn80dpq9wx095agzk1mg-X-Restart-Triggers-polkit
/nix/store/2ha1vckjhpxng60x9bga9md1nmark4fb-unit-polkit.service
/nix/store/7c07nyaa8xx1h96csdg6g32mmalc8inq-unit-accounts-daemon.service
/nix/store/qxh1ddw2yb9is6x6vi76wxpk1p068qnj-dbus-1
/nix/store/frkh1yfv4xhpls0gilb0jjrh7kcb2f8p-X-Restart-Triggers-dbus
/nix/store/i4mm0v4d98q208ly6ip40fn53lbphcyd-unit-dbus.service
/nix/store/40crqqzgp4r04w63qj471b73a01ciiyr-system-units
/nix/store/9f34nqy3p9znrw1haqiwbfh9mkpaw1lj-unit-dbus.service
/nix/store/n3hxi9svl2zn795hz8mm3gn4h4hgk14r-user-units
/nix/store/3i4n077rn5924f673ln2dwh539cchid7-etc
/nix/store/md1vsx6qgd54d97y9nh459rqkchmdy3v-unit-dbus.service
/nix/store/dxbmxv2w7781850jrzwlq2zai5vylw34-X-Restart-Triggers-polkit
/nix/store/q1az3bqp5p333078i72pqrld0jn3wvap-unit-polkit.service
/nix/store/sr4r47hyq1jd3w577jlv12bhq47hscqx-unit-accounts-daemon.service
/nix/store/a4gci3kajhmia7qc2das35cn81bqg46x-system-units
/nix/store/avdg80jz3vdqzzdicz3gl31w65357999-nixos-system-nixos-25.11.20250719.c87b95e
/nix/store/nigksj39vyb3a231kpyw95hfr7bkd4c0-user-units
/nix/store/mwa8crn0r6bwlccd9vzcvxzvglxck8g2-etc
/nix/store/q636argnlrn7iyx78dwg1mwc4j5fxl3l-nixos-system-nixos-25.11.20250723.fc02ee7
```

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.11 (Xantusia), 25.11.20250723.fc02ee7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8797hshpb8qqgfqnyqm8af2rd17lhrva-source`
