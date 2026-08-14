From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flutter347: init at 3.47.0
Date: Fri, 14 Aug 2026 17:56:48 +0000
Message-ID: <552567.r4939921793@nixpkgs.nixlore.dev>
In-Reply-To: <552567@nixpkgs.nixlore.dev>
References: <552567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552567#pullrequestreview-4939921793
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
┃ error: Cannot build '/nix/store/7n8bx17bv3m9570y2cl6sz10abwd874f-flutter-sdk-flutter_web_plugins.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/n84wi05swywp65qkap4q4jkydg0q6x2y-flutter-sdk-flutter_web_plugins
┃ error: Cannot build '/nix/store/c52xj8qim1kl1m8p1vls15vwfy2gyaic-flutter-sdk-flutter_test.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/9db1dcsf4z48540x5n43xshi6dn3nrh6-flutter-sdk-flutter_test
┃ error: Cannot build '/nix/store/b6kdbkccg547iqp1mwr3rl3q716798pv-flutter-sdk-flutter_localizations.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/q0y5s9d3fdchakpxszb9sx4n7sxsfcdk-flutter-sdk-flutter_localizations
┃ error: Cannot build '/nix/store/fj56j329pfnv8qf6qv8423ias5k55566-flutter-sdk-flutter_driver.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/qh2bjdfyk2crs4siacr1yshwhmagvhdg-flutter-sdk-flutter_driver
┃ error: Cannot build '/nix/store/lm43as24inaagjih24yms6ckv5qacqmv-flutter-sdk-flutter.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/11vp2arba78l40i5wr2lkvkmb10f1bhk-flutter-sdk-flutter
┃ error: Cannot build '/nix/store/fw1095qqnm6v6dz95yjdh19x88rimr2i-flutter-wrapped-3.47.0-sdk-links.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/3zxzgbcf8b4prgwjzl9dgpr4w71cj76z-flutter-wrapped-3.47.0-sdk-links
┃ error: Cannot build '/nix/store/z2n2p33b5zh6pksgjww2qwxdqn3k5br8-flutter-cache-dir.drv'.
┃        Reason: 2 dependencies failed.
┃        Output paths:
┃          /nix/store/6gsb9xrwiyhydk6ri0kqq44r4kvnpn2s-flutter-cache-dir
┃ error: Cannot build '/nix/store/vm7a6vybv43c5i59qs5anrkdijfnasng-flutter-wrapped-3.47.0-sdk-links.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/6n8zmnxg1pzcyj4dw9v8ryqbpvyfxb51-flutter-wrapped-3.47.0-sdk-links
┃ error: Cannot build '/nix/store/3ipv3k0nz1r3k30g5nd67kh2g9q35lbr-flutter-cache-dir.drv'.
┃        Reason: 2 dependencies failed.
┃        Output paths:
┃          /nix/store/9fz5jmbhssg907nd9ifv7h965akfi7v9-flutter-cache-dir
┃ error: Cannot build '/nix/store/7s7iya0plmddyfqfn6x1km949fdlcsvx-flutter-artifacts-universal-aarch64-li…
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/ywfh7yw3lp1b9vablp9fpr16cnfngd0c-flutter-artifacts-universal-aarch64-linux
┃ error: hash mismatch in fixed-output derivation '/nix/store/mxwhrzij04gm77ab7g0zyd5rx31if73m-flutter-ar…
┃          specified: sha256-cfBb5bFjq4gf0zc6I7r2CajZOad1X3zYFdqvsoIzOlM=
┃             got:    sha256-r1y7KANJziEP0PAMmwZaj6wKLMg0ijunYvA8VO6UDxo=
┃ error: Cannot build '/nix/store/bm1rny0iyj4ck5x9j4zx66abb8wjr1qj-flutter-artifacts-linux-aarch64-linux.…
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/7kafksp2g7mrmz464yif49py877zilvb-flutter-artifacts-linux-aarch64-linux
┃ error: hash mismatch in fixed-output derivation '/nix/store/kyfcvncpp9gyz5nirki3k06hb8fi4565-flutter-ar…
┃          specified: sha256-9hhmo/w/8mv3QVv0W+2Tkz5h0HQqQ6z5dfctmvvldOo=
┃             got:    sha256-b+70ax/GeP6pAXOejPcpwt1CN7hLFL/1xj2rKFWyvdU=
```
Flutter 3.47 has a bad hash
