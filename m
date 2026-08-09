From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] n8n: 2.32.6 -> 2.33.7
Date: Sun, 09 Aug 2026 09:25:30 +0000
Message-ID: <550721.r4891028244@nixpkgs.nixlore.dev>
In-Reply-To: <550721@nixpkgs.nixlore.dev>
References: <550721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550721#pullrequestreview-4891028244
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

NixOS test is failing

```console
vm-test-run-n8n> machine_simple # [  325.518710] systemd[1]: n8n.service: Main process exited, code=exited, status=1/FAILURE
vm-test-run-n8n> machine_simple # [  325.520470] systemd[1]: n8n.service: Failed with result 'exit-code'.
vm-test-run-n8n> machine_simple # [  325.524545] systemd[1]: n8n.service: Consumed 7.581s CPU time over 14.177s wall clock time, 389M memory peak.
vm-test-run-n8n> machine_simple # [  325.699971] systemd[1]: n8n.service: Scheduled restart job, restart counter is at 21.
```
