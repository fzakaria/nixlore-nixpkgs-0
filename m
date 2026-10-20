From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Tue, 20 Oct 2026 16:55:34 +0000
Message-ID: <438725.c6296350942@nixpkgs.nixlore.dev>
In-Reply-To: <438725@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#issuecomment-6296350942
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438725 --additional-package atlantis.passthru.tests`
Commit: `7e3d214178a99489a553a3d0cd27f630bf0be155`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- atlantis.passthru.tests.atlantis

---

atlantis.passthru.tests.atlantis
<pre>machine # [   43.655782] gitea[917]: 2026/10/20 16:55:02 HTTPRequest [I] router: completed POST /api/v1/repos/test/infra/issues/1/comments for 127.0.0.1:50536, 201 Created in 147.2ms @ repo/issue_comment.go:344(repo.CreateIssueComment)
machine # [   43.665200] atlantis[1118]: {&quot;level&quot;:&quot;info&quot;,&quot;ts&quot;:&quot;2026-10-20T16:55:02.207Z&quot;,&quot;caller&quot;:&quot;gitea/client.go:341&quot;,&quot;msg&quot;:&quot;Updating Gitea check status for &#x27;atlantis/apply: ./default&#x27; to &#x27;success&#x27;&quot;,&quot;json&quot;:{&quot;repo&quot;:&quot;test/infra&quot;,&quot;pull&quot;:&quot;1&quot;}}
machine # [   43.680654] gitea[917]: 2026/10/20 16:55:02 HTTPRequest [I] router: completed GET /api/v1/repos/test/infra/issues/1/comments for 127.0.0.1:41344, 200 OK in 25.6ms @ repo/issue_comment.go:28(repo.ListIssueComments)
machine: (finished: waiting for success: curl --fail -s http://127.0.0.1:3000/api/v1/repos/test/infra/issues/1/comments -H &#x27;Authorization: token 9685294a40ced5bc8a19791d178315716b0df40d&#x27; | jq -r &#x27;.[].body&#x27; | grep -i &#x27;Apply complete&#x27;, in 1.14 seconds)
(finished: subtest: Verify Atlantis executes apply on comment, in 1.28 seconds)
subtest: Credentials are exposed through their systemd credential paths
machine: waiting for unit atlantis-credentials.path
!!! Test &quot;Credentials are exposed through their systemd credential paths&quot; failed with error: &quot;unit &quot;atlantis-credentials.path&quot; is inactive and there are no pending jobs&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 112, in &lt;module&gt;
!!!     machine.wait_for_unit(&quot;atlantis-credentials.path&quot;)
!!!
!!! RequestedAssertionFailed: unit &quot;atlantis-credentials.path&quot; is inactive and there are no pending jobs
cleanup
kill QemuMachine (pid 46)
machine # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14)
machine # [2026-10-20T16:55:02Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-10-20T16:55:02Z INFO  virtiofsd] Client disconnected, shutting down
machine # [2026-10-20T16:55:02Z INFO  virtiofsd] Client disconnected, shutting down
(finished: cleanup, in 0.23 seconds)</pre>
