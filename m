From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpauth: 2.6.5 -> 3.0.1
Date: Sun, 11 Oct 2026 15:18:15 +0000
Message-ID: <572690.c6110503752@nixpkgs.nixlore.dev>
In-Reply-To: <572690@nixpkgs.nixlore.dev>
References: <572690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572690#issuecomment-6110503752
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572690 --include-pr 564418 --tests`
Commit: `f5bb2bb6147c4775ee9748cc4109b1d7f7a2b0ca`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gpclient

  :white_check_mark: 1 test built:

- gpauth.tests.runtime-tls

  :white_check_mark: 1 package built:

- gpauth

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gpclient

  :white_check_mark: 1 test built:

- gpauth.tests.runtime-tls

  :white_check_mark: 1 package built:

- gpauth

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gpclient

  :white_check_mark: 1 test built:

- gpauth.tests.runtime-tls

  :white_check_mark: 1 package built:

- gpauth

---

gpclient
<pre>https://cache.nixos.org/nar/10z9h8sf0rvbnmimh9n7hm99pp0ggpx99sfs9f420hg3wvqlw3wv.nar.zst
https://cache.nixos.org/nar/023m2lwk8mvpw82xg079clp5nkv67rxidbzyp8b2zqi5lb78igsh.nar.zst
https://cache.nixos.org/nar/0w736m2hdgylxw0ay8i0bvpz3grx1amvnia9y06ynh2w1rrs0a9n.nar.zst
https://cache.nixos.org/nar/1dwab78fpbnxsy9bh0xa0l4qdmir2lknz5zna13srlz04508i5vx.nar.zst
https://cache.nixos.org/nar/0x7f9vqh6l8jmbiljgbgxb22lpql6pzf4rywxr60c0fnjfdf9mby.nar.zst
https://cache.nixos.org/nar/0pvngw0z7wiq4iwmxq4i9xh589ixgb8rmwj6lpldww5bhlshk9md.nar.zst
https://cache.nixos.org/nar/03r9w9rdd7vavv8arkwhxbykjw254pnjlnnpdavcp0r761amzscx.nar.zst
https://attic.home.arpa/default/s1a84lr1xjgsf6770ssggmz6hla2i36a.narinfo
https://cache.ihar.dev/github/s1a84lr1xjgsf6770ssggmz6hla2i36a.narinfo
https://cache.nixos.org/s1a84lr1xjgsf6770ssggmz6hla2i36a.narinfo
https://cache.saumon.network/proxmox-nixos/s1a84lr1xjgsf6770ssggmz6hla2i36a.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/p433waqcycbxyczlncgfyfkkryvc774m-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
substituteStream() in derivation gpclient-3.0.1: ERROR: pattern /usr/local/libexec/gpclient/hipreport.sh doesn&#x27;t match anything in file &#x27;crates/openconnect/src/vpn_utils.rs&#x27;</pre>

---

gpclient
<pre>https://cache.nixos.org/74xvflzqp1xihfmbx6zlj4c1x2qlm6gz.narinfo
https://nix-community.cachix.org/74xvflzqp1xihfmbx6zlj4c1x2qlm6gz.narinfo
https://temp-cache.nix-community.org/74xvflzqp1xihfmbx6zlj4c1x2qlm6gz.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/p433waqcycbxyczlncgfyfkkryvc774m-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
substituteStream() in derivation gpclient-3.0.1: ERROR: pattern /usr/local/libexec/gpclient/hipreport.sh doesn&#x27;t match anything in file &#x27;crates/openconnect/src/vpn_utils.rs&#x27;</pre>

---

gpclient
<pre>https://cache.nixos.org/nar/08ysjv4wz1bm3fpm2jzbxvv04av3z782pm2g9ig4292w2bb40a0f.nar.zst
https://cache.nixos.org/nar/17v3ah1v42203jyi7526ambb7lbi25vyp8bbpyyf2n1r1l6gj2q6.nar.zst
https://cache.nixos.org/nar/0cizknb1qq5gjhgw060g1k9kvh2bd2mxdac679m4wk1v8x8xh9dv.nar.zst
https://cache.nixos.org/nar/0sibnk7d81wl95vrsimyx47455pdbfi8gcm74yd66n73n9gz5kfw.nar.zst
https://cache.nixos.org/nar/10pkwapcjrmhalh1s87yd3r1rz8h5jabv8pymgd97pazq3pxwvzb.nar.zst
https://cache.nixos.org/nar/0aqagv6a3n81nsi1qaaw99ik5khch7xzrq9ww88wf2vfv2r7dpz1.nar.zst
https://attic.home.arpa/default/nar/cn3379jgzj8055x98m7nn14xa8r2p4jk.nar
https://attic.home.arpa/default/0ddn6jh6f6g5icm9ign5slwbr5gfqv3x.narinfo
https://cache.ihar.dev/github/0ddn6jh6f6g5icm9ign5slwbr5gfqv3x.narinfo
https://cache.nixos.org/0ddn6jh6f6g5icm9ign5slwbr5gfqv3x.narinfo
https://cache.saumon.network/proxmox-nixos/0ddn6jh6f6g5icm9ign5slwbr5gfqv3x.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/p433waqcycbxyczlncgfyfkkryvc774m-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
substituteStream() in derivation gpclient-3.0.1: ERROR: pattern /usr/local/libexec/gpclient/hipreport.sh doesn&#x27;t match anything in file &#x27;crates/openconnect/src/vpn_utils.rs&#x27;</pre>
