From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-ff: drop
Date: Mon, 03 Nov 2025 01:38:52 +0000
Message-ID: <457684.c3478655598@nixpkgs.nixlore.dev>
In-Reply-To: <457684@nixpkgs.nixlore.dev>
References: <457684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457684#issuecomment-3478655598
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457684 --package nixosTests.curl-impersonate`
Commit: `27f6954f514f6de4127943e7ae84355b89b5b91a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.curl-impersonate

---

Error logs: `x86_64-linux`

nixosTests.curl-impersonate
<pre>curl # + cd tests
curl # + pytest . --install-dir ../usr --capture-interface eth1 --exitfirst -k &#x27;not test_http2_headers&#x27;
curl # Traceback (most recent call last):
curl #   File &quot;/nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/bin/pytest&quot;, line 5, in &lt;module&gt;
curl #     from pytest import console_main
curl # ModuleNotFoundError: No module named &#x27;pytest&#x27;
curl: output:
!!! Test &quot;Run curl-impersonate tests&quot; failed with error: &quot;command `/nix/store/lbnnmbqapi9rlxanmq1ib9gzm9lnzpfr-curl-impersonate-test` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 14, in &lt;module&gt;
!!!     curl.succeed(&quot;/nix/store/lbnnmbqapi9rlxanmq1ib9gzm9lnzpfr-curl-impersonate-test&quot;)
!!!
!!! RequestedAssertionFailed: command `/nix/store/lbnnmbqapi9rlxanmq1ib9gzm9lnzpfr-curl-impersonate-test` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13)
kill machine (pid 32)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>
