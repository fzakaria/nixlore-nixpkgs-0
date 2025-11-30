From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Sun, 30 Nov 2025 17:15:11 +0000
Message-ID: <461756.c3592869624@nixpkgs.nixlore.dev>
In-Reply-To: <461756@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#issuecomment-3592869624
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461756`
Commit: `9b998b6e9cfd72b9744d69565751a2451363db2b`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 29 packages failed to build:

- auto-editor
- balls
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- mosdepth
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimdow
- nimlangserver
- nimmm
- nitch
- nitter
- nrpl
- promexplorer
- snekim
- swaycwd
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native
- ttop

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 29 packages failed to build:

- auto-editor
- balls
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- mosdepth
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimdow
- nimlangserver
- nimmm
- nitch
- nitter
- nrpl
- promexplorer
- snekim
- swaycwd
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native
- ttop

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `x86_64-darwin`

  :x: 22 packages failed to build:

- auto-editor
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nitter
- nrpl
- promexplorer
- snekim
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-darwin`

  :x: 21 packages failed to build:

- auto-editor
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nitter
- promexplorer
- snekim
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native

  :white_check_mark: 1 package built:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

auto-editor
<pre>https://cache.nixos.org/nar/1hcxyhps9gdlncin1n8r8w56zp1n1p482r2g6hn44wqn30rp0i0b.nar.xz
https://cache.nixos.org/nar/0b9kpssfcm3abffc2yf0pjbci08j95lwjzhj22xqp0amqcv28hkn.nar.xz
https://cache.nixos.org/nar/16iz5wfzh18shwk81jpydzxwqxz9m1afpdi473n6fnav85cgi50r.nar.xz
https://cache.nixos.org/nar/02ahx6z0mm1969qb72mn8ljz49lkk0dlsz0jn1a1ybdcbqms6hkb.nar.xz
https://cache.nixos.org/nar/16xn73g83m58icnd3n1dyp6bi18l5i4sxsfw8x7kb7rmcqpkpqbr.nar.xz
https://cache.nixos.org/nar/0cnj9zyhclj8rk8p7k4n3v218mhqv8aqrdq3hdw8gfzsf8yafw57.nar.xz
https://cache.nixos.org/nar/00qc2lv5p5psa1fbp2xk95v7d1wk0f6pa8s9pal3mdw0hivk98is.nar.xz
https://cache.nixos.org/nar/0c6n73b2pyzv18jf7jxvv7bbpgpkiqhl12k16l2zs988nb2rag1c.nar.xz
https://cache.nixos.org/5smw4sciymm88yxq6jrjciav5kvl3zm8.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/xkynl6sh45m27258j3wpzhxpbj5nbkn6-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

base45
<pre>https://cache.nixos.org/bmynn60wg9z3i4afh6zclc6v4w15chd0.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/qqrzsh9b50k4bcyyf1rw0h8imsypml0a-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

c2nim
<pre>https://cache.nixos.org/i11a248f8sp7s6h7bbsmfr0q1sfsdwd1.narinfo
https://cache.nixos.org/nar/1kwb9xhrfy46dpvbnr0gzdv7zwj6k22gr9g1i5kzirqixgi7pzsl.nar.xz
https://cache.nixos.org/p9jbdvxpdjsglh968qpfik559sp8i1m9.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/i11a248f8sp7s6h7bbsmfr0q1sfsdwd1-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

emocli
<pre>https://cache.nixos.org/1hqa8sr68whjxg4831y516brf8qbpmpi.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/flz3kqkmqsagzcrr1w755xi7gm6kyic3-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

hottext
<pre>https://cache.nixos.org/nar/1nnxvvfgbxbbxp3gcynh658cla9fj1zxnx3xshp3gjwqvwhyymc1.nar.xz
https://cache.nixos.org/nar/0avz6sgb6fymmpz2r5i93qm1in7mwagl935mmx4857ackjp6wiah.nar.xz
https://cache.nixos.org/nar/1ig7wk1zq01fzsx0njll0cz8yn666q453pv87z1nqs18bh2qrj0v.nar.xz
https://cache.nixos.org/nar/1r0s24lii521i8ja2fsa8w8j9lcgj9hzhi4x52wgy24mbz595sfb.nar.xz
https://cache.nixos.org/nar/1pfnwmbpw4sl3d3xk5n5khjkk01arsxw7kndnl989qmqp4cz9mqf.nar.xz
https://cache.nixos.org/nar/0j3v68i9kjsvja3n2j44s3836zga15nll3669qvbwwyd4m63r0cn.nar.xz
https://cache.nixos.org/nar/1dp5vig17y2107437g4gqnqxi8364imwibwgmyx2yd6i06gp0awd.nar.xz
https://cache.nixos.org/nar/140nn8nqrw6r2vjmjhnyyfi2yfipsgkl7s9jjfpcxm6dfp9mliyd.nar.xz
https://cache.nixos.org/fv1r7qj7qy8br8965ggf739w1s3km0sf.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/1c4ngvvyj6rs0bhxgydjk6zlrm6x3h2x-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

min
<pre>https://cache.nixos.org/pdanvnfgixiv5pgf7wmjc5drjf7h71ym.narinfo
https://cache.nixos.org/pwg2mjzk9z6r7q6zp07f0nsrbcpi6s0b.narinfo
https://cache.nixos.org/nar/0mlczjmppka9mbbzbp6w03x3qmvy4y0msmd240l6krl5mbzi1ffg.nar.xz
https://cache.nixos.org/nar/0j92aax1ccqly232dpmk87rl6p7l8x4srq46a0lz445gybnhmb2d.nar.xz
https://cache.nixos.org/nar/0bchhqf7kbvy20x213cjfyf5q3bvi0f56x73szh60ljrvcvp3b3v.nar.xz
https://cache.nixos.org/nar/0rv1fj0p10fg2yh4czcvp6m923n9vn7qlmqldfpwp1sks824dfyz.nar.xz
https://cache.nixos.org/nar/1ic94l5qfh205yi1skz816spcrsb4aczyhd6add6dc43m6rq9wk5.nar.xz
https://cache.nixos.org/nar/0h441f4pybbms5vlbi2idlc55p3asfz018s4v8wzr43vq5xkphbx.nar.xz
https://cache.nixos.org/xxpscjjlaa272r0048sw5629kz9y23cv.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/pdanvnfgixiv5pgf7wmjc5drjf7h71ym-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

mosdepth
<pre>https://cache.nixos.org/nar/08r33ppjlvrszi5fpdjdfwgbrjcv62lyi38vgl055wkgd7ymi593.nar.xz
https://cache.nixos.org/nar/1hvhify84jcjsjq97gh9ndzljn7asvbhz1672b1mmv1dxrffb7sp.nar.xz
https://cache.nixos.org/nar/03w7cc4mhkkc61dmyz3pmkg9y3knn7q7qhdbnd186z4h3069k0h0.nar.xz
https://cache.nixos.org/nar/1yj04bxq5z791dhjpqzpbny9gzfbqngg61xvl0j0f6qah4p52phs.nar.xz
https://cache.nixos.org/nar/1drh4rk1f17qlx3dfcmh68013bm6gyg173kkilzdlq5vrwmwmnbi.nar.xz
https://cache.nixos.org/nar/19925iz2mghvff7xihjz8sfiig827jnjb7gipjv5apfsmmv6zyl7.nar.xz
https://cache.nixos.org/nar/1cr9b0c2f3by90siv1s6q54kwm13bs398zksvrd3i2v422s3p189.nar.xz
https://cache.nixos.org/vc3ghswb4jwxr3xj95a6zk9j300811vn.narinfo
Using versionCheckHook
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/fan7i71isbx2bgjff553f1273m37j0fv-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

nim-atlas
<pre>https://cache.nixos.org/m098x1m47jyirfpcqsv9lp6w28sijg7h.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/8gbcaqn0dmb8045avfkxkynh0a8npf8d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

nim-unwrapped
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/8mm1kmdm70kxnbbvdz41fmr79619dzqv-nim-2.2.6.tar.xz
source root is nim-2.2.6
setting SOURCE_DATE_EPOCH to timestamp 1761876165 of file &quot;nim-2.2.6/tests/xml/ttree_replace1.nim&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
applying patch /nix/store/qib1fp5s39njlxs4s01p6789fd4qnvfv-NIM_CONFIG_DIR.patch
patching file compiler/nimconf.nim
Hunk #1 succeeded at 238 with fuzz 1 (offset 13 lines).
applying patch /nix/store/gx5bghycv7l3f4mcnw13592n95f1kj05-nixbuild.patch
patching file lib/pure/dynlib.nim
Hunk #1 succeeded at 45 with fuzz 2 (offset -11 lines).
Hunk #2 succeeded at 87 with fuzz 1 (offset -11 lines).
applying patch /nix/store/5hz1y0h02n46h879gidcr5xa25avlsr6-extra-mangling-2.patch
patching file compiler/modulegraphs.nim
Hunk #1 succeeded at 506 (offset 3 lines).
patching file compiler/modulepaths.nim
Hunk #1 succeeded at 83 with fuzz 2 (offset 4 lines).
Hunk #2 FAILED at 98.
1 out of 2 hunks FAILED -- saving rejects to file compiler/modulepaths.nim.rej</pre>

nimdow
<pre>https://cache.nixos.org/8qaywzr8nzsiddjba77nhf75hzmxx0d9.narinfo
https://cache.nixos.org/nar/0l0y1k68xj831rf7qcs6dpqmj4ilp1npsh1bn4lx8lrbsf39x5fj.nar.xz
https://cache.nixos.org/nar/1hjzqrajxislmsc9libd90gcsyiz197dbi0fc9895vpk253jr2qg.nar.xz
https://cache.nixos.org/nar/0mqawk6r0dw8527sr6ybzwc71dnmz3x5k512d1y489a5wwvpvnip.nar.xz
https://cache.nixos.org/nar/0xkyncpaj1s00z0kwshx9ns7nbg52hm9y9q9ggyfbnwb2ba4ss1y.nar.xz
https://cache.nixos.org/nar/162hcdilx9q6l14z891wg6m0r6lxfarh8vbr8dm7aymm4skafz1h.nar.xz
https://cache.nixos.org/nar/1cq8f1qixrjyyzvflmr5zz4z6kpk5ipk0jn6gcdisrygzhn0f2n7.nar.xz
https://cache.nixos.org/kprx533mpnvr0pa7i1vj48dn5iyhc7gg.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/i4n9pz1rrfdhws819y9ih8n648vs5imn-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
substituteStream() in derivation nimdow-0.7.41: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;src/nimdowpkg/config/configloader.nim&#x27;)
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

nimlangserver
<pre>https://cache.nixos.org/3rrg3kgka200jz3y0ncv9jpza3zizfp6.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/902sgnsgf52g5gbv20vdl36h9rsjnm5d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

nimmm
<pre>https://cache.nixos.org/1zb9fs43w3pqm4vab637d4pqfbjwbyh5.narinfo
https://cache.nixos.org/612hrg1w1jp8p6xgm7idv7vx1vl39rd2.narinfo
https://cache.nixos.org/h8ljs57izqr4hdpbm3yz0zbbn4w0z6qw.narinfo
https://cache.nixos.org/iind3bj55g57gd9x36spz4w31xkviivf.narinfo
https://cache.nixos.org/nar/0ygg1qblmgfx4i7aky5ra41f57hp0l2ssxmnsq8bqknfw2r4c5k2.nar.xz
https://cache.nixos.org/nar/0xhfawqslagk5dazw61v1bxd7qw6c5ki5w5dh5bhk01m3lhgfpm6.nar.xz
https://cache.nixos.org/nar/15nai1sch6z3caq7vaqg9jh4j8jg24f38cazgpkxvlpfn176xpad.nar.xz
https://cache.nixos.org/nar/128q715biw0z9aapb4dy4n18r91890h0m8fn3i0skr0xhdds9yra.nar.xz
https://cache.nixos.org/sslw7l9x275iqbsz1i58bgizvh3xlayi.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/h67672ir95rzqb06gg3b04lfbzrpgqxa-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

nitch
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/j8rrjvqs1lp61lvk0mc1yhs1gxsyamw7-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
applying patch /nix/store/5gdm03d8kbz4yranvf2w4y77v141fqnm-6831cf96144f58c4da298a0bc9b50d33056f6c08.patch
patching file src/assets/logos.nim
patching file src/nitches/getLogo.nim
patching file src/nitches/getPkgs.nim
patching file src/funcs/packages/getNixPkgs.nim
applying patch /nix/store/2pzvn85x03v1gfbvdg5cqh0cvz8d9v18-ff10dea47dbc4d9736bd839b87869f53166cf395.patch
patching file README.md
patching file src/funcs/drawing.nim
patching file templates/colorTest.nim
patching file templates/data.dat
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

nitter
<pre>https://cache.nixos.org/nar/0lm6l73l68jrf2pn0p3ia6afnv917gkvzf37qdw39ikhp9i2mrn5.nar.xz
https://cache.nixos.org/nar/0vpawx0as6g32a3yalqg0yg0s0prg57wzay052sj1y2m9l0n4bdh.nar.xz
https://cache.nixos.org/nar/0g4hwwgmzn9510r4pl548lsjndlmkxjjsayjpl9c9clm10x371qa.nar.xz
https://cache.nixos.org/nar/0ncb2l9x7pl0jldxgvmg6zdjp82wdrn296zrf347cxpnzcv42bwv.nar.xz
https://cache.nixos.org/nar/0vzd4620zy8h11f0673y55q7492xfpmkdyh930izczx33ddmslpv.nar.xz
https://cache.nixos.org/nar/1zn04pn6hzmchss60vrpxj10vqdpk6dizyv7af238wssy3nz3b9l.nar.xz
https://cache.nixos.org/2fqlp0cw7nkgfdn9i92g72yn7wr32zs4.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/j3qr6bghms0g8yvbid2s1p3adq9xnmns-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
applying patch /nix/store/51s50v1fr82dsnc50b9bk0jy0kqkp6aq-nitter-version.patch
patching file src/views/about.nim
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

promexplorer
<pre>https://cache.nixos.org/4qlbjrqbry5p7vmfnqi1qq4fjsgmrwyi.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/r0rhycs95qxqa7rwqh0qa5hvdn7icwlp-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

snekim
<pre>https://cache.nixos.org/nar/0wwahr6hsc3zl7wr57l40yrziiqbv5k9gyn61g914g5q26piindh.nar.xz
https://cache.nixos.org/nar/0zym58450vni48plpvsd3v44s8z18qg2i8k7f9vxyhmp2ln8ljzj.nar.xz
https://cache.nixos.org/nar/0c2zqyjm1gjh451ybagnij9yzcf7qi7kfr32mz0rglidbbf1bzc8.nar.xz
https://cache.nixos.org/nar/02m56ky639ij6j7lq4y559wkv59d5a4l48h22iwnslpjl9wfg0vy.nar.xz
https://cache.nixos.org/nar/0i7m1f9fknyd1a6hj0hhl6yipyr2j407938m3icilx8dwzpbbdrn.nar.xz
https://cache.nixos.org/nar/0990brl69a29k0w57ypv7qd436hzr031c7fs0s01lj5r3b6mkghj.nar.xz
https://cache.nixos.org/nar/1vn79w15anqlpy7ag6ja3dwplr3f4ci1zgjya0im75qgmpncnd0w.nar.xz
https://cache.nixos.org/nar/0mhwjs64vnn9ybwym1ab5yhcjvsz435783g8nl3d7ip1npfg0rin.nar.xz
https://cache.nixos.org/30jpvhcvn86bdv6x9y8z3yvjgpk2mg7p.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/xibb5rj59h6lrx9g10pmi9labvcq86vy-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

swaycwd
<pre>https://cache.nixos.org/n01w3mksh27dbmswvjzdygfkl7vk6vl9.narinfo
https://cache.nixos.org/nar/0mjmbnjrjrc9m9ncclp6jnm8ijql5918nmbyspgzclmyg0nxmg2y.nar.xz
https://cache.nixos.org/d1zp94zbvhdzqws273lc4hlb443g19xd.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/n01w3mksh27dbmswvjzdygfkl7vk6vl9-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

tridactyl-native
<pre>https://cache.nixos.org/54j73x13c53iiy9p8z1pwx531cycvfmj.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/kikz0frnb6am2nq7rjhk6169dmmw22q3-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

ttop
<pre>https://cache.nixos.org/rapy1zbiz17bg6fkzw4zdyv9961j1acc.narinfo
https://cache.nixos.org/zcd2hmjxlkp1bpb7c9xrpg153ssj3w0b.narinfo
https://cache.nixos.org/nar/0qrdzpyvwdwcx77r5xg63l44dk4si92i28781xav9r4h072x562s.nar.xz
https://cache.nixos.org/nar/03rcw6gg73g269nhda8y390v9951kw2svj50dq667jdd8d40i2mj.nar.xz
https://cache.nixos.org/nar/013f411l8p5shp6ax2blsngqv43ssfs6qyrchal7zi6wvpspq1md.nar.xz
https://cache.nixos.org/nar/1qs4qhnr0l89n7d5x611sk9k1vqk80da948xkasdc1s0wmm012gl.nar.xz
https://cache.nixos.org/nar/0vyijx8vvv3wfhhsf0i8nrlvq0lb421agisp9f1vvcraxj6bx0gr.nar.xz
https://cache.nixos.org/nar/1nsclhfh320bi43779i6kaz8g06wl17mvvnd3g3kd16xnwxq9bi1.nar.xz
https://cache.nixos.org/laq0axxc7qrwwlrh8705fvc0gl3bbjqx.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/rapy1zbiz17bg6fkzw4zdyv9961j1acc-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/s3w5m3spa1g71hx0yb82lvk6394j3w5j-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

---

Error logs: `aarch64-linux`

auto-editor
<pre>https://cache.nixos.org/nar/19ahwzfji212x2ss6xkgz9pw2cfhmzf1g16gqmfvhfw7r5v5z1zi.nar.xz
https://cache.nixos.org/nar/0ry5gnjabf9h5ag11d4mmrn8wxa2d4pr54rxih0n6gd2585ckb63.nar.xz
https://cache.nixos.org/nar/1wljjc7qcijaalz6lrn7fx22vfqc72kn2z7ylfqdjhi3r2k4wizg.nar.xz
https://cache.nixos.org/nar/1i719gcysg4pl8hpybpkfb2hw9s613xngchh8wxdpn6zc2fk7pg5.nar.xz
https://cache.nixos.org/nar/0dxw69si766r9i30a745wg0zqxny8bwgbhyzbxivrw01pxm2r13g.nar.xz
https://cache.nixos.org/nar/0wskiwhp6kzz4qsyhpwvraf9myxmy61f1zdg72m0pxdv3sfqxvmr.nar.xz
https://cache.nixos.org/nar/1ivysy54dp54pvrhhxvq26sm5zfd7gapqyxx63wmkz0wl7nj6b8a.nar.xz
https://cache.nixos.org/nar/0faibsb1dfznsf395i861dspklsk09hksvv8pmg9jp46iws5xdpx.nar.xz
https://cache.nixos.org/c7qw1213n7lwvay7rc13s60db234m3kw.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/xkynl6sh45m27258j3wpzhxpbj5nbkn6-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

base45
<pre>https://cache.nixos.org/qqrzsh9b50k4bcyyf1rw0h8imsypml0a.narinfo
https://cache.nixos.org/nar/1fgg3r99890p076si91h4l9h264qins0cy2aj612rjrwbhpig44s.nar.xz
https://cache.nixos.org/fhcqlwixz4jyhwwn0lpxzxg2vyhf6kbz.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/qqrzsh9b50k4bcyyf1rw0h8imsypml0a-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

c2nim
<pre>https://cache.nixos.org/wnr1gwn6hib4f6p8620lv6mqd258izm3.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/i11a248f8sp7s6h7bbsmfr0q1sfsdwd1-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

emocli
<pre>https://cache.nixos.org/flz3kqkmqsagzcrr1w755xi7gm6kyic3.narinfo
https://cache.nixos.org/nar/0mvscssz2pivvwn8v6c7p6vh50dhgjxpnp98fp49hqb12vc2faab.nar.xz
https://cache.nixos.org/m7bdlbvdfb6v0wdzy9rffgq5ji2q6jn1.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/flz3kqkmqsagzcrr1w755xi7gm6kyic3-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

hottext
<pre>https://cache.nixos.org/nar/12v02ixw9s4hkgssipn28aa77wi8n835lcvkrlb092w66pph2j3z.nar.xz
https://cache.nixos.org/nar/0b5qx827hgf12hr6kp4m5yc7lwn527iffwzmzxwx2kz67rpxlynn.nar.xz
https://cache.nixos.org/nar/0xsp5xfyia1dyf68b279prdx71y3vjbx61pfdpmdkwd2gd0xzz4p.nar.xz
https://cache.nixos.org/nar/113yxhgg6ca2w3ym2y8315nhvd0jjm48nzyf6k9pbcsrrmhlliq7.nar.xz
https://cache.nixos.org/nar/13a9kidy5l6phhhr3qhzr113zrjvi6nb2yjbk2r2kkyjkg3i0lxs.nar.xz
https://cache.nixos.org/nar/1nf9hrkxwbsylac0s8mpy19mcrs2vjgzhvxcqh4qqi3bgxfzq5h0.nar.xz
https://cache.nixos.org/nar/07wkh8gdp1rw34ar8d8nknmpn0g170ryc8xhhqrxa74zrcknhrki.nar.xz
https://cache.nixos.org/nar/18543q83hk4a23z1hsjwy1hwdd71ki1mqgzd8bz44h6apgc56fgq.nar.xz
https://cache.nixos.org/7m9qzmw01yz2agjmypxqfly0n1g50jps.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/1c4ngvvyj6rs0bhxgydjk6zlrm6x3h2x-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

min
<pre>https://cache.nixos.org/pc9kxprx6sxmz4crfrmilh7hvw831ap5.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/pdanvnfgixiv5pgf7wmjc5drjf7h71ym-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

mosdepth
<pre>https://cache.nixos.org/xz0wxribmwk1533d08l41w300l8gvz4l.narinfo
https://cache.nixos.org/22c38c7mbpnq0bil1i28m3a1lv7qz30r.narinfo
https://cache.nixos.org/nar/0dg0cd4601559j0gcqakfr32xl8hc8y3dhswr9666dj5wabhyr7n.nar.xz
https://cache.nixos.org/nar/08r33ppjlvrszi5fpdjdfwgbrjcv62lyi38vgl055wkgd7ymi593.nar.xz
https://cache.nixos.org/nxss70y50h3z5fa9y6v73q7bayj5qncj.narinfo
Using versionCheckHook
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/fan7i71isbx2bgjff553f1273m37j0fv-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

nim-atlas
<pre>https://cache.nixos.org/8gbcaqn0dmb8045avfkxkynh0a8npf8d.narinfo
https://cache.nixos.org/pq8b7fb3282g68pmk14mbyi20qn6chid.narinfo
https://cache.nixos.org/wb6q44n9kcb5acmaa4rgqsajadx1fhhl.narinfo
https://cache.nixos.org/nar/12kl36sd92081zxynvq65vlcx4b0jnx1ga1c22s99grbp1z4b8jh.nar.xz
https://cache.nixos.org/nar/00am1v2rgyfl01x1vxd96kjwn2h70r2zcjamvmiwhcd294jh3k2l.nar.xz
https://cache.nixos.org/nar/1b3x3msxbk5v96prj6457vz5g48r9g4vxnx77jmid081m1zww57i.nar.xz
https://cache.nixos.org/gdh3gvbsih49r14lf42qhwdsqy3wbxac.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/8gbcaqn0dmb8045avfkxkynh0a8npf8d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

nim-unwrapped
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/8mm1kmdm70kxnbbvdz41fmr79619dzqv-nim-2.2.6.tar.xz
source root is nim-2.2.6
setting SOURCE_DATE_EPOCH to timestamp 1761876165 of file &quot;nim-2.2.6/tests/xml/ttree_replace1.nim&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
applying patch /nix/store/qib1fp5s39njlxs4s01p6789fd4qnvfv-NIM_CONFIG_DIR.patch
patching file compiler/nimconf.nim
Hunk #1 succeeded at 238 with fuzz 1 (offset 13 lines).
applying patch /nix/store/gx5bghycv7l3f4mcnw13592n95f1kj05-nixbuild.patch
patching file lib/pure/dynlib.nim
Hunk #1 succeeded at 45 with fuzz 2 (offset -11 lines).
Hunk #2 succeeded at 87 with fuzz 1 (offset -11 lines).
applying patch /nix/store/5hz1y0h02n46h879gidcr5xa25avlsr6-extra-mangling-2.patch
patching file compiler/modulegraphs.nim
Hunk #1 succeeded at 506 (offset 3 lines).
patching file compiler/modulepaths.nim
Hunk #1 succeeded at 83 with fuzz 2 (offset 4 lines).
Hunk #2 FAILED at 98.
1 out of 2 hunks FAILED -- saving rejects to file compiler/modulepaths.nim.rej</pre>

nimdow
<pre>https://cache.nixos.org/nar/1fi9vi5kbzycybpazrisz08zhvl7w0ps7mqhnxvnaxf4ksmv7gv0.nar.xz
https://cache.nixos.org/nar/1fg5my099ky3svlrf16l942ch34bvqday3drs13wnypq44jwhg2r.nar.xz
https://cache.nixos.org/nar/078zzw2a1iwid51mmqdbvf6h5gvlgygvly8c7qqrbixjp0751na6.nar.xz
https://cache.nixos.org/nar/17j123pq0w31619pb6h1v00zc50gw6mnaba3jiism0g1i6gqjzf0.nar.xz
https://cache.nixos.org/nar/16073icy3hqwd1xplf0gsv7mm966lga5dmzw8yxrzph90jpshws6.nar.xz
https://cache.nixos.org/nar/0pzyz13zmw4baj3v76dhlh9nmzw5wj4f0l6bzmxxq2xgsxmpf2jm.nar.xz
https://cache.nixos.org/nar/0d4c0ya7f2khqw2d6bmizrgmp4zwzbbwwcklr8fqhdbjby8x86kd.nar.xz
https://cache.nixos.org/kk1ypyv9apxqr05cxpd0w6lmqyiasnxf.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/i4n9pz1rrfdhws819y9ih8n648vs5imn-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
substituteStream() in derivation nimdow-0.7.41: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;src/nimdowpkg/config/configloader.nim&#x27;)
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

nimlangserver
<pre>https://cache.nixos.org/nar/037vnrz2vix4jbvl9z063kwzqklzrfmqbsxh2zp1p7320klz03v1.nar.xz
https://cache.nixos.org/nar/1gjr4pkq1s446p92xnp9yds92kckkkfvs8hzwfb3jk4yzwgl4y24.nar.xz
https://cache.nixos.org/nar/1ia5p95717ql9cz0jz0f4d7bd94f7d3446qcb0nbdqaa2xifqwsy.nar.xz
https://cache.nixos.org/nar/115wrypqfdb831ig51sg3x751s4vnih86mb71ck136vscjrsx4n2.nar.xz
https://cache.nixos.org/nar/1r807j3sjyl9ppp4vdzrdr2kfiz624w1rf2nqj580hj13q61n007.nar.xz
https://cache.nixos.org/nar/1vizxmhs4imziyz4naz1gf9nx3qb0mrishc1c3ks671c02dlj6g0.nar.xz
https://cache.nixos.org/nar/16x4f9plmlwjhj0dpp8qan2sqs0w4pk6x14m5kj1xz5hx6234l74.nar.xz
https://cache.nixos.org/nar/1brbd15ifvqvz77ppi2x72x7phdjz4575hn2g41rj3hcc8gjbqw9.nar.xz
https://cache.nixos.org/611s9k2khxnzikjsaqcw0c78617k6i4c.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/902sgnsgf52g5gbv20vdl36h9rsjnm5d-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

nimmm
<pre>https://cache.nixos.org/nar/1yaxcvxva0vcplrbi7rs19zyp97xpzhr82327mbr80w9nnq71gpk.nar.xz
https://cache.nixos.org/nar/1jfz1w1jn11z9dkdya2cjfpvryjp8wclazjbxspcw1napl1yx2yf.nar.xz
https://cache.nixos.org/nar/0gis4g2l4mzzb0vpk2xkh96rsvs30kmckgk0vxjs3x26hv0rqa33.nar.xz
https://cache.nixos.org/nar/1yf09clnh9gdmvih074fmq5dz021m7k6pvbqqaj4kg84smlwrp0q.nar.xz
https://cache.nixos.org/nar/1960z8vb02rxvvmy0pzaw0fx3gcxkqhdzihdm2x6yf2598ly5i57.nar.xz
https://cache.nixos.org/nar/1b19qfgblmsc3bvh277daczabb5900y9j86jldsqbj8z21h6ikzx.nar.xz
https://cache.nixos.org/nar/1q11lhrvanr9lhhh7wbdf306r98840xssvvnjbff2c051zvk3smw.nar.xz
https://cache.nixos.org/nar/1srv085wfgpqp5kdpjs4inw0gr6js3w9yz6bcv0skbavvfcpzpyk.nar.xz
https://cache.nixos.org/i5ijg472jmpxc303mdngn1apl51hzh0j.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/h67672ir95rzqb06gg3b04lfbzrpgqxa-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

nitch
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/j8rrjvqs1lp61lvk0mc1yhs1gxsyamw7-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
applying patch /nix/store/5gdm03d8kbz4yranvf2w4y77v141fqnm-6831cf96144f58c4da298a0bc9b50d33056f6c08.patch
patching file src/assets/logos.nim
patching file src/nitches/getLogo.nim
patching file src/nitches/getPkgs.nim
patching file src/funcs/packages/getNixPkgs.nim
applying patch /nix/store/2pzvn85x03v1gfbvdg5cqh0cvz8d9v18-ff10dea47dbc4d9736bd839b87869f53166cf395.patch
patching file README.md
patching file src/funcs/drawing.nim
patching file templates/colorTest.nim
patching file templates/data.dat
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

nitter
<pre>https://cache.nixos.org/aw5kj7j5zpzynxdnwl8qhbkclfpd9rpg.narinfo
https://cache.nixos.org/nar/16i93x054kh8xnsl7wh9kl3rwmfcmc0cc58qmdhyqbrlqf0f2yis.nar.xz
https://cache.nixos.org/4gj9ds9xqv43pp3w5dxrqy9pa58003xc.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/j3qr6bghms0g8yvbid2s1p3adq9xnmns-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
applying patch /nix/store/xcmr6yf6rmnwbadxqwv1kpq86wz7xx74-nitter-version.patch
patching file src/views/about.nim
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

promexplorer
<pre>https://cache.nixos.org/cc92pd8hk4qm9606p9jfk1ly7ap4cnpj.narinfo
https://cache.nixos.org/r0rhycs95qxqa7rwqh0qa5hvdn7icwlp.narinfo
https://cache.nixos.org/3lmm3z36qn4gz7bfa209zv0pqrpm3di9.narinfo
https://cache.nixos.org/nar/0xjg82v3mw9i81cps9c2fisk1dff6gvw1r70fsqp3wfnc05kzh34.nar.xz
https://cache.nixos.org/nar/19556zbmsv4vc652jwqks6v311by9m0fq42gq8dhb3dnami1sq4b.nar.xz
https://cache.nixos.org/nar/09kbifdf2jzw5x4sd7ydjfvw3dynflbjmwbkg24wxfa8bi0zhrr3.nar.xz
https://cache.nixos.org/kf1s5p615i57g6far2zmy8rg0wb8ypdf.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/r0rhycs95qxqa7rwqh0qa5hvdn7icwlp-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

snekim
<pre>https://cache.nixos.org/nar/0vfbysdfxy2xw0w8a410lyilns5djw973sbgn0hfga8kabg84nbm.nar.xz
https://cache.nixos.org/nar/1bpcqj0as969n9kh5h0511197dbhf2c2wypkbfzzxp521nljhpqq.nar.xz
https://cache.nixos.org/nar/1vyyigg1pj8b47kbrc8rvyrgibva417iqwgpk78v4g2r3xfx67na.nar.xz
https://cache.nixos.org/nar/1wjg3iskqa88nm3wmmyjxyhpsrf1dy67fynlisvzi9z61k5cs8hh.nar.xz
https://cache.nixos.org/nar/019ig8rgcnfqs7fa4k3fp60bldiinbnvsagqpg7lpf5c27s7dn1a.nar.xz
https://cache.nixos.org/nar/04gxmrsj4pixvg915cb6q47yz9cfgv0bhs9gd5bg5gsgff2wv56x.nar.xz
https://cache.nixos.org/nar/0alhm75wgb9gsxzkninpkyghkk7r757f4276s8f2rbqcx6k2fpkk.nar.xz
https://cache.nixos.org/nar/0vjyhhc7p7638pdrsq36xkpvlncpgca6ma9d4bwzq6swydi01z79.nar.xz
https://cache.nixos.org/nvhllx2gcz8yh9067c8f648ahxcmrm9c.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/xibb5rj59h6lrx9g10pmi9labvcq86vy-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

swaycwd
<pre>https://cache.nixos.org/8phw97p697vf2f0v9wp43jz589r95sbz.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/n01w3mksh27dbmswvjzdygfkl7vk6vl9-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

tridactyl-native
<pre>https://cache.nixos.org/wpilzdf8vdwp7w129yrl821p9qvl3ky3.narinfo
https://cache.nixos.org/y6w1gzbf6i691z35rbn6kzrmf1n5bmdc.narinfo
https://cache.nixos.org/zxwn3pihp2ciq7v5adgggj8s1q7xv2px.narinfo
https://cache.nixos.org/nar/0nyc1qj6f6013nkfcrlz0pnvbqachcp7m88g7fb99qpsa3x3b9g8.nar.xz
https://cache.nixos.org/nar/0ph0a8ap1ziphfbnb4g5ry6sshims0bryb79agsym7dxzzfxn5h3.nar.xz
https://cache.nixos.org/nar/0h9cvvdiy3bf67ak42yzsz03q16mjcvm431c5s6q8r80wpiip456.nar.xz
https://cache.nixos.org/nar/0x9fwn3ffsxjr3rkac8z5mijzhb3fqhk9m1ahn82pbfwrippc9gj.nar.xz
https://cache.nixos.org/nar/1kxvj4ib26833w9wpsb6wn6rab0nw69kc9j84652n2wlfcj13n1d.nar.xz
https://cache.nixos.org/bj54ddir9fcgfi9krj6wx2849l8xhx81.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/kikz0frnb6am2nq7rjhk6169dmmw22q3-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

ttop
<pre>https://cache.nixos.org/6wvik3rglg8qx93ap42h43zr4gwvimpk.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/rapy1zbiz17bg6fkzw4zdyv9961j1acc-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
/nix/store/pm4wbkdadhx5gjz435cyjm646kzp6ddi-stdenv-linux/setup: line 1758: nim_builder: command not found</pre>

---

Error logs: `x86_64-darwin`

c2nim
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/i11a248f8sp7s6h7bbsmfr0q1sfsdwd1-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/store/nq5a7s4z5bkzk653mx94s9n8jnsl9s64-stdenv-darwin/setup: line 1766: nim_builder: command not found</pre>

emocli
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/flz3kqkmqsagzcrr1w755xi7gm6kyic3-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/store/nq5a7s4z5bkzk653mx94s9n8jnsl9s64-stdenv-darwin/setup: line 1766: nim_builder: command not found</pre>

hottext
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1c4ngvvyj6rs0bhxgydjk6zlrm6x3h2x-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }</pre>

min
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/pdanvnfgixiv5pgf7wmjc5drjf7h71ym-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/store/nq5a7s4z5bkzk653mx94s9n8jnsl9s64-stdenv-darwin/setup: line 1766: nim_builder: command not found</pre>

nim-unwrapped
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8mm1kmdm70kxnbbvdz41fmr79619dzqv-nim-2.2.6.tar.xz
source root is nim-2.2.6
setting SOURCE_DATE_EPOCH to timestamp 1761876165 of file &quot;nim-2.2.6/tests/xml/ttree_replace1.nim&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/qib1fp5s39njlxs4s01p6789fd4qnvfv-NIM_CONFIG_DIR.patch
patching file compiler/nimconf.nim
Hunk #1 succeeded at 238 with fuzz 1 (offset 13 lines).
applying patch /nix/store/gx5bghycv7l3f4mcnw13592n95f1kj05-nixbuild.patch
patching file lib/pure/dynlib.nim
Hunk #1 succeeded at 45 with fuzz 2 (offset -11 lines).
Hunk #2 succeeded at 87 with fuzz 1 (offset -11 lines).
applying patch /nix/store/5hz1y0h02n46h879gidcr5xa25avlsr6-extra-mangling-2.patch
patching file compiler/modulegraphs.nim
Hunk #1 succeeded at 506 (offset 3 lines).
patching file compiler/modulepaths.nim
Hunk #1 succeeded at 83 with fuzz 2 (offset 4 lines).
Hunk #2 FAILED at 98.
1 out of 2 hunks FAILED -- saving rejects to file compiler/modulepaths.nim.rej</pre>

nimlangserver
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/902sgnsgf52g5gbv20vdl36h9rsjnm5d-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/store/nq5a7s4z5bkzk653mx94s9n8jnsl9s64-stdenv-darwin/setup: line 1766: nim_builder: command not found</pre>

nitter
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/j3qr6bghms0g8yvbid2s1p3adq9xnmns-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/93xn4d9icmyrxw0d8q45251dlwf0z45v-nitter-version.patch
patching file src/views/about.nim
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/store/nq5a7s4z5bkzk653mx94s9n8jnsl9s64-stdenv-darwin/setup: line 1766: nim_builder: command not found</pre>

promexplorer
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/r0rhycs95qxqa7rwqh0qa5hvdn7icwlp-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/store/nq5a7s4z5bkzk653mx94s9n8jnsl9s64-stdenv-darwin/setup: line 1766: nim_builder: command not found</pre>

snekim
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/xibb5rj59h6lrx9g10pmi9labvcq86vy-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/store/nq5a7s4z5bkzk653mx94s9n8jnsl9s64-stdenv-darwin/setup: line 1766: nim_builder: command not found</pre>

tridactyl-native
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/kikz0frnb6am2nq7rjhk6169dmmw22q3-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
/nix/store/nq5a7s4z5bkzk653mx94s9n8jnsl9s64-stdenv-darwin/setup: line 1766: nim_builder: command not found</pre>

---
WARNING: Some logs were not included in this report: there were too many.
