From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-tools: added meta.mainProgram to dockerTools.streamLayeredImage
Date: Sun, 07 Sep 2025 23:52:05 +0000
Message-ID: <439374.c3264161356@nixpkgs.nixlore.dev>
In-Reply-To: <439374@nixpkgs.nixlore.dev>
References: <439374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439374#issuecomment-3264161356
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439374`
Commit: [`8f773af9b9419855aaca3ddc1dcbd5428d39d6a5`](https://github.com/NixOS/nixpkgs/commit/8f773af9b9419855aaca3ddc1dcbd5428d39d6a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f773af9b9419855aaca3ddc1dcbd5428d39d6a5..pull/439374/head))
Merge: [`9dff19864cbde7d1798a650b87db6a134ae6398d`](https://github.com/NixOS/nixpkgs/commit/9dff19864cbde7d1798a650b87db6a134ae6398d)

Logs: https://github.com/c4patino/nixpkgs-review-gha/actions/runs/17534991677

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 2 packages failed to build:

- nixpkgs-manual
- tests.devShellTools.nixos

---

Error logs: `x86_64-linux`

nixpkgs-manual
<pre>  22 ┆ ```

caused by:
processing included file release-notes/rl-439374.section.md

At line 8:
   5 ┆ ```{=include=} sections
   6 ┆ rl-2511.section.md
   7 ┆ rl-2505.section.md
   8 ┃ rl-439374.section.md
   9 ┆ ```

caused by:
expected title (h1) heading

At line 1:
   1 ┃ ## Breaking change: streamLayeredImage script invocation
   2 ┆ 
   3 ┆ The way the `streamLayeredImage` script is run has changed in this release (see PR #439374). You must now invoke the script using the new path:
   4 ┆ </pre>
</details>
<details>
<summary>tests.devShellTools.nixos</summary>
<pre>docker # Adding manifests...
docker # Done.
docker # [  438.934408] dockerd[877]: time=&quot;2025-09-07T23:16:36.137991092Z&quot; level=info msg=&quot;Layer sha256:a3f35910ea90c05594581fa87a35e4a4a5aab400ddf69ad7f79ed6b1e1c9a0ac cleaned up&quot;
docker # [  438.967866] dockerd[877]: time=&quot;2025-09-07T23:16:36.170866499Z&quot; level=info msg=&quot;Layer sha256:d07f16e20f117aa6116cacb42311c7af4095c20c1dd330bbd60ef284d88a19ac cleaned up&quot;
docker # [  438.989801] dockerd[877]: time=&quot;2025-09-07T23:16:36.193630845Z&quot; level=info msg=&quot;Layer sha256:7db6d8a15d22947a2aad21cbbb90d1a43c9de6610426e213a7409410df8e40a2 cleaned up&quot;
docker # [  439.008239] dockerd[877]: time=&quot;2025-09-07T23:16:36.211919761Z&quot; level=info msg=&quot;Layer sha256:48affc6d0256b97f056ee728920c579704516408efd39b10a077f40e28091856 cleaned up&quot;
docker # [  439.016172] dockerd[877]: time=&quot;2025-09-07T23:16:36.219653147Z&quot; level=info msg=&quot;Layer sha256:8f372e6b826972535906d237cc7fc18c035669abe7150ffc7d0e090d2aed1c06 cleaned up&quot;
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
(finished: cleanup, in 0.00 seconds)</pre>
</details>
</details>


---
### `aarch64-linux`
<details>
  <summary>:fast_forward: 1 package blacklisted:</summary>
  <ul>
    <li>tests.nixos-functions.nixos-test</li>
  </ul>
</details>
<details>
  <summary>:x: 2 packages failed to build:</summary>
  <ul>
    <li>nixpkgs-manual</li>
    <li>tests.devShellTools.nixos</li>
  </ul>
</details>

---
<details>
<summary>Error logs: `aarch64-linux`</summary>
<details>
<summary>nixpkgs-manual</summary>
<pre>  22 ┆ ```
caused by:
processing included file release-notes/rl-439374.section.md

At line 8:
   5 ┆ ```{=include=} sections
   6 ┆ rl-2511.section.md
   7 ┆ rl-2505.section.md
   8 ┃ rl-439374.section.md
   9 ┆ ```
caused by:
expected title (h1) heading

At line 1:
   1 ┃ ## Breaking change: streamLayeredImage script invocation
   2 ┆
   3 ┆ The way the `streamLayeredImage` script is run has changed in this release (see PR #439374). You must now invoke the script using the new path:
   4 ┆ </pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nixpkgs-manual

---

Error logs: `x86_64-darwin`

nixpkgs-manual
<pre>  22 ┆ ```

caused by:
processing included file release-notes/rl-439374.section.md

At line 8:
   5 ┆ ```{=include=} sections
   6 ┆ rl-2511.section.md
   7 ┆ rl-2505.section.md
   8 ┃ rl-439374.section.md
   9 ┆ ```

caused by:
expected title (h1) heading

At line 1:
   1 ┃ ## Breaking change: streamLayeredImage script invocation
   2 ┆ 
   3 ┆ The way the `streamLayeredImage` script is run has changed in this release (see PR #439374). You must now invoke the script using the new path:
   4 ┆ </pre>
</details>
</details>


---
### `aarch64-darwin` (sandbox = true)
<details>
  <summary>:x: 1 package failed to build:</summary>
  <ul>
    <li>nixpkgs-manual</li>
  </ul>
</details>

---
<details>
<summary>Error logs: `aarch64-darwin`</summary>
<details>
<summary>nixpkgs-manual</summary>
<pre>  22 ┆ ```
caused by:
processing included file release-notes/rl-439374.section.md

At line 8:
   5 ┆ ```{=include=} sections
   6 ┆ rl-2511.section.md
   7 ┆ rl-2505.section.md
   8 ┃ rl-439374.section.md
   9 ┆ ```
caused by:
expected title (h1) heading

At line 1:
   1 ┃ ## Breaking change: streamLayeredImage script invocation
   2 ┆
   3 ┆ The way the `streamLayeredImage` script is run has changed in this release (see PR #439374). You must now invoke the script using the new path:
   4 ┆ </pre>
