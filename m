From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-fido2-hmac: 0.3.0 -> 0.3.1
Date: Sun, 24 Aug 2025 17:02:05 +0000
Message-ID: <434072.c3218239708@nixpkgs.nixlore.dev>
In-Reply-To: <434072@nixpkgs.nixlore.dev>
References: <434072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434072#issuecomment-3218239708
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434072`
Commit: `de628424d8346c5e06d80cc2d84883832d45e46a`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- age-plugin-fido2-hmac

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- age-plugin-fido2-hmac

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- age-plugin-fido2-hmac

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- age-plugin-fido2-hmac

---

Error logs: `x86_64-darwin`

age-plugin-fido2-hmac
<pre>https://cache.nixos.org/ck3jpzfnzj49hnf1va1yqq24f74pjr0i.narinfo
https://cache.nixos.org/yviqfnkn486mb5s85qjh1jbv5v4p09mf.narinfo
https://cache.nixos.org/6gx1f95dh9yw9h4jcw7vf36fkf91g90h.narinfo
https://cache.nixos.org/76s6zaw9jg8rm68cczld24f7448x0i9z.narinfo
https://cache.nixos.org/nar/0khypm2dqp8aq6a0wknm0d3vz08vfxcji9bf9r2bjaxpyrppg2l4.nar.xz
https://cache.nixos.org/nar/17j0sqz2s2ka5lssdv7g9pw576iacwqq0kdpkxbpjfydp71jz2xf.nar.xz
https://cache.nixos.org/nar/14zqyb8f2wa2gc9a2hsdibwxp4kplx8x6sbggbbmiqqqprqjspca.nar.xz
https://cache.nixos.org/nar/13cxw7wxwvllr7dv6z39ijlifrajaakm31m0fa3v1q8s0f7wdrw0.nar.xz
https://cache.nixos.org/xmn2mlfjngmhkr6ldi0r3x0j2jz2lfls.narinfo
https://nix-community.cachix.org/xmn2mlfjngmhkr6ldi0r3x0j2jz2lfls.narinfo
https://temp-cache.nix-community.org/xmn2mlfjngmhkr6ldi0r3x0j2jz2lfls.narinfo
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/l1k1fg24j155wxil15xbzxdhi3qaszan-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
chmod: cannot access 'vendor/github.com/keys-pub/go-libfido2': No such file or directory</pre>

---

Error logs: `aarch64-darwin`

age-plugin-fido2-hmac
<pre>https://cache.nixos.org/nar/0c9sk5faq26sq3p6n1b22l7l44rn2igx3cz67xwaylf6s7vxwiyr.nar.xz
https://cache.nixos.org/nar/1v60xa5di6brs1qrgqpvbh70rqp1b55mv0raj81nrx0msbqdiffh.nar.xz
https://cache.nixos.org/nar/0w8ccwhk8jyb84cscdq6dkjdxix4yjgzqnmvpkr6zzp992iffhva.nar.xz
https://cache.nixos.org/nar/1hkmdvzkycy2238rwxkzzyladb7g8vk0m0am9w8ydl94nhjpz09n.nar.xz
https://cache.nixos.org/nar/04h49s6s5l609q6n2zfrvd65f7wni3dmszw1xq8md332mppvx03g.nar.xz
https://cache.nixos.org/nar/04nd6nvl8k1aq97mlwydkwaxn6z1m2ilm955mwmf1i2q5dxnrgr5.nar.xz
https://cache.nixos.org/b39r0p19s8mv3a5lpz3n4a0k1naxxxdq.narinfo
https://nix-community.cachix.org/b39r0p19s8mv3a5lpz3n4a0k1naxxxdq.narinfo
https://temp-cache.nix-community.org/b39r0p19s8mv3a5lpz3n4a0k1naxxxdq.narinfo
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/l1k1fg24j155wxil15xbzxdhi3qaszan-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
chmod: cannot access 'vendor/github.com/keys-pub/go-libfido2': No such file or directory</pre>
