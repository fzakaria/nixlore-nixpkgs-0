From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Thu, 22 Oct 2026 14:41:12 +0000
Message-ID: <567242.c6343507589@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-6343507589
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`e76230dd1635d9df5ae191dcfdedf6d7fc79d2aa`](https://github.com/NixOS/nixpkgs/commit/e76230dd1635d9df5ae191dcfdedf6d7fc79d2aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e76230dd1635d9df5ae191dcfdedf6d7fc79d2aa..pull/567242/head))
Merge: [`7f7ed16359e83f696fb82426889f3c586c77a5ae`](https://github.com/NixOS/nixpkgs/commit/7f7ed16359e83f696fb82426889f3c586c77a5ae)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/39794486444

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/9q89xsbvyrzwxs2gybhv3w9cabxphiqh-paperclip-0.3.1-unstable-2026-10-22
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.paperclip

  :white_check_mark: 1 package built:

- paperclip

---

Error logs: `x86_64-linux`

nixosTests.paperclip
<pre>{&quot;runs&quot;: {}}
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 50, in &lt;module&gt;
!!!     invoke()
!!!   File &quot;&lt;string&gt;&quot;, line 41, in invoke
!!!     controller.wait_until_succeeds(f&quot;curl -fsS -b /run/board-cookies {board_url}/api/heartbeat-runs/{run_id} | jq -e &#x27;.status == \&quot;succeeded\&quot;&#x27;&quot;, timeout=120)
!!!
!!! RequestedAssertionFailed: action timed out after 120.81 seconds (timeout=120.0)
cleanup
kill QemuMachine (pid 87)
controller # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14)
controller # [2026-10-22T14:40:40Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-22T14:40:40Z INFO  virtiofsd] Client disconnected, shutting down
controller # [2026-10-22T14:40:40Z INFO  virtiofsd] Client disconnected, shutting down
kill QemuMachine (pid 45)
worker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14)
worker # [2026-10-22T14:40:40Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-22T14:40:40Z INFO  virtiofsd] Client disconnected, shutting down
worker # [2026-10-22T14:40:40Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.55 seconds)</pre>
