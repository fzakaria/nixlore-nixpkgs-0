From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Sat, 08 Aug 2026 23:58:13 +0000
Message-ID: <548582.c5228872393@nixpkgs.nixlore.dev>
In-Reply-To: <548582@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#issuecomment-5228872393
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548582`
Commit: `cfbc5b2219d059cfe9c3b457e6a4176b2b54a5b9`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- macs2
- napari
- spoolman

  :white_check_mark: 5 packages built:

- brutalmaze
- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- qemu_full
- sambaFull (samba4Full)

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- macs2
- napari
- qemu_full
- spoolman

  :white_check_mark: 1 package built:

- brutalmaze

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- macs2
- spoolman

---

ceph
<pre>Rewriting #!/nix/store/rzpv2vlq1zmhjqjinjgff1v83nw0b3hz-bash-5.3p15/bin/sh to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
Rewriting #!/nix/store/rzpv2vlq1zmhjqjinjgff1v83nw0b3hz-bash-5.3p15/bin/bash to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
Rewriting #!/nix/store/dd6a79bi7ig8i31nl1pzykfjc9v965rl-python3-3.12.13-env/bin/python3.12 to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
wrapping `/nix/store/1xw2ng25q65cdsrpsyqljk6m0vxsqfwa-ceph-20.2.2/bin/cephadm&#x27;...
Rewriting #!/nix/store/dd6a79bi7ig8i31nl1pzykfjc9v965rl-python3-3.12.13-env/bin/python3.12 to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
wrapping `/nix/store/1xw2ng25q65cdsrpsyqljk6m0vxsqfwa-ceph-20.2.2/bin/cephfs-top&#x27;...
Rewriting #!/nix/store/rzpv2vlq1zmhjqjinjgff1v83nw0b3hz-bash-5.3p15/bin/bash to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
Rewriting #!/nix/store/dd6a79bi7ig8i31nl1pzykfjc9v965rl-python3-3.12.13-env/bin/python3.12 to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
wrapping `/nix/store/1xw2ng25q65cdsrpsyqljk6m0vxsqfwa-ceph-20.2.2/bin/ceph-crash&#x27;...
Rewriting #!/nix/store/dd6a79bi7ig8i31nl1pzykfjc9v965rl-python3-3.12.13-env/bin/python3 to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
wrapping `/nix/store/1xw2ng25q65cdsrpsyqljk6m0vxsqfwa-ceph-20.2.2/bin/mount.fuse.ceph&#x27;...
Rewriting #!/nix/store/rzpv2vlq1zmhjqjinjgff1v83nw0b3hz-bash-5.3p15/bin/bash to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
Rewriting #!/nix/store/dd6a79bi7ig8i31nl1pzykfjc9v965rl-python3-3.12.13-env/bin/python3.12 to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
wrapping `/nix/store/1xw2ng25q65cdsrpsyqljk6m0vxsqfwa-ceph-20.2.2/bin/cephfs-shell&#x27;...
Rewriting #!/nix/store/dd6a79bi7ig8i31nl1pzykfjc9v965rl-python3-3.12.13-env/bin/python3.12 to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
wrapping `/nix/store/1xw2ng25q65cdsrpsyqljk6m0vxsqfwa-ceph-20.2.2/bin/ceph-volume-systemd&#x27;...
Rewriting #!/nix/store/rzpv2vlq1zmhjqjinjgff1v83nw0b3hz-bash-5.3p15/bin/sh to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
Rewriting #!/nix/store/rzpv2vlq1zmhjqjinjgff1v83nw0b3hz-bash-5.3p15/bin/bash to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
Rewriting #!/nix/store/rzpv2vlq1zmhjqjinjgff1v83nw0b3hz-bash-5.3p15/bin/sh to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13
Rewriting #!/nix/store/rzpv2vlq1zmhjqjinjgff1v83nw0b3hz-bash-5.3p15/bin/sh to #!/nix/store/0fvick5jp1i2v98lk5r7zix15mrdl1vk-python3-3.12.13</pre>

ceph-csi
<pre>unpacking source archive /nix/store/gvmpp08g8nkqjphwdfcdnlrj2nnhhnib-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/rzpv2vlq1zmhjqjinjgff1v83nw0b3hz-bash-5.3p15/bin/bash
cephcsi image settings: quay.io/cephcsi/cephcsi version v3.16.2
/nix/store/rzpv2vlq1zmhjqjinjgff1v83nw0b3hz-bash-5.3p15/bin/bash: line 1: git: command not found
if [ ! -d ./vendor ]; then (go mod tidy &amp;&amp; go mod vendor); fi
GOOS=linux go build -tags=tentacle,ceph_preview -mod vendor -a -ldflags &#x27;-X github.com/ceph/ceph-csi/internal/util.GitCommit= -X github.com/ceph/ceph-csi/internal/util.DriverVersion=v3.16.2&#x27; -o _output/cephcsi ./cmd/
buildPhase completed in 38 seconds
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/n3cjca81s4wk859b6xxqkwr2byh21alj-ceph-csi-3.16.2
shrinking /nix/store/n3cjca81s4wk859b6xxqkwr2byh21alj-ceph-csi-3.16.2/bin/cephcsi
checking for references to /build/ in /nix/store/n3cjca81s4wk859b6xxqkwr2byh21alj-ceph-csi-3.16.2...
patching script interpreter paths in /nix/store/n3cjca81s4wk859b6xxqkwr2byh21alj-ceph-csi-3.16.2
stripping (with command strip and flags -S -p) in  /nix/store/n3cjca81s4wk859b6xxqkwr2byh21alj-ceph-csi-3.16.2/bin</pre>
