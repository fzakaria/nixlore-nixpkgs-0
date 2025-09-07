From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-tools: added meta.mainProgram to dockerTools.streamLayeredImage
Date: Sun, 07 Sep 2025 18:50:25 +0000
Message-ID: <439374.c3263969447@nixpkgs.nixlore.dev>
In-Reply-To: <439374@nixpkgs.nixlore.dev>
References: <439374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439374#issuecomment-3263969447
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439374`
Commit: [`83ab9be62cfb065c13afbc1704b6e5d81a8de08f`](https://github.com/NixOS/nixpkgs/commit/83ab9be62cfb065c13afbc1704b6e5d81a8de08f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83ab9be62cfb065c13afbc1704b6e5d81a8de08f..pull/439374/head))
Merge: [`2b1aba786ed720c2051586e10634f855d98f2bbd`](https://github.com/NixOS/nixpkgs/commit/2b1aba786ed720c2051586e10634f855d98f2bbd)

Logs: https://github.com/c4patino/nixpkgs-review-gha/actions/runs/17532317885

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.nixos

---

Error logs: `x86_64-linux`

tests.devShellTools.nixos
<pre>docker # Adding manifests...
docker # Done.
docker # [  440.012478] dockerd[875]: time=&quot;2025-09-07T18:50:09.219774670Z&quot; level=info msg=&quot;Layer sha256:a3f35910ea90c05594581fa87a35e4a4a5aab400ddf69ad7f79ed6b1e1c9a0ac cleaned up&quot;
docker # [  440.045099] dockerd[875]: time=&quot;2025-09-07T18:50:09.252443627Z&quot; level=info msg=&quot;Layer sha256:d07f16e20f117aa6116cacb42311c7af4095c20c1dd330bbd60ef284d88a19ac cleaned up&quot;
docker # [  440.066284] dockerd[875]: time=&quot;2025-09-07T18:50:09.273785725Z&quot; level=info msg=&quot;Layer sha256:7db6d8a15d22947a2aad21cbbb90d1a43c9de6610426e213a7409410df8e40a2 cleaned up&quot;
docker # [  440.083599] dockerd[875]: time=&quot;2025-09-07T18:50:09.291187657Z&quot; level=info msg=&quot;Layer sha256:48affc6d0256b97f056ee728920c579704516408efd39b10a077f40e28091856 cleaned up&quot;
docker # [  440.091161] dockerd[875]: time=&quot;2025-09-07T18:50:09.298502553Z&quot; level=info msg=&quot;Layer sha256:8f372e6b826972535906d237cc7fc18c035669abe7150ffc7d0e090d2aed1c06 cleaned up&quot;
docker # write /nix/store/qdknxw57cwy1jkrhq7fzmiis73j42jv6-gcc-14.3.0/libexec/gcc/x86_64-unknown-linux-gnu/14.3.0/lto1: no space left on device
docker: output:
!!! Test &quot;buildNixShellImage: home directory is writable by default&quot; failed with error: &quot;command `/nix/store/4la598vlbqnmd9hj0042cy0v6kjz196h-stream-nix-shell-writable-home/bin/stream-nix-shell-writable-home | docker load` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 46, in &lt;module&gt;
!!!     docker.succeed(
!!!
!!! RequestedAssertionFailed: command `/nix/store/4la598vlbqnmd9hj0042cy0v6kjz196h-stream-nix-shell-writable-home/bin/stream-nix-shell-writable-home | docker load` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.devShellTools.nixos

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
