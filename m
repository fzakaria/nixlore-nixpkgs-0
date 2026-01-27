From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 2.4.1 -> 2.5.2
Date: Tue, 27 Jan 2026 22:00:14 +0000
Message-ID: <484507.c3807744464@nixpkgs.nixlore.dev>
In-Reply-To: <484507@nixpkgs.nixlore.dev>
References: <484507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484507#issuecomment-3807744464
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484507`
Commit: `65dfe7f6b2269db982f28784a65ff2721fb96c80`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- immich
- immich-cli

  :white_check_mark: 2 packages built:

- immich-machine-learning
- immich-machine-learning.dist

---

Error logs: `x86_64-linux`

immich
<pre>copying path &#x27;/nix/store/s3ds4smhj3s2kwwbazz4qz6lrhv7zqvn-imagemagick-7.1.2-12-doc&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/0zs1d1bbm4acv4r7x56ynf913rw73z90-node-gyp-12.1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ci0lav1zwlj8mgr83fcigm9pc8fnkrhk-vvenc-1.14.0-lib&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/dhnnh2sak8y0yxy8zl2hpcmb1nd4802v-libdicom-1.0.5&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/awvfzhw0x420piyhdx28ql24gpxnwipz-matio-1.5.29&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/vn80jn5hqiqmpg5d829c9fs657r9y28k-esbuild-0.25.5&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/iz39ix7vfvs0nfj47hwv2m6fch95kcc7-cgif-0.5.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/v09hmc17rlranb0684nr4221p51d593a-tdb-1.4.15&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/kv031q13ajzb4sxs0whncrdjqs1rd3p5-samba-4.22.6&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/6lnshnbym85mvakgm1gw0g6wxv05bvxz-openslide-4.0.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ndqsxkk3pbb5996ij9sk35nmdfh3v9my-vvenc-1.14.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/6yffbnbcghjh1ypn86d1432i6wmfrv20-vips-8.17.3&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/pj6ixbvy24gfsb68p7i0214dgwnwm3lf-imagemagick-7.1.2-12-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/gld0x6sdspl5ip659qcjcimrq1n1hfz9-vips-8.17.3-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9rw43br00izm27f8wgpp0f4rqwcxs9fb-vips-8.17.3-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/qwfacsbmnalgzskd3q42gbrndj3yi07d-source
source root is source
Running phase: patchPhase
substituteStream() in derivation immich-2.5.0: ERROR: pattern \`/usr/lib/postgresql/\$\{databaseMajorVersion\}/bin/pg_dumpall\` doesn&#x27;t match anything in file &#x27;server/src/services/backup.service.ts&#x27;</pre>

immich-cli
<pre>copying path &#x27;/nix/store/bgv3ksm34nsqrj72agl4590vhh6dp8n6-pnpm-config-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/qwfacsbmnalgzskd3q42gbrndj3yi07d-source
source root is source
Running phase: patchPhase
error: update immich-cli version to 2.2.106</pre>
