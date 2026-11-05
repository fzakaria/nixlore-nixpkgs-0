From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] nixosTests.galene: fix stream test
Date: Thu, 05 Nov 2026 18:18:20 +0000
Message-ID: <583711.c6665709927@nixpkgs.nixlore.dev>
In-Reply-To: <583711@nixpkgs.nixlore.dev>
References: <583711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583711#issuecomment-6665709927
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the file-transfer test is succeeding instead of failing silently.

```
vm-test-run-galene-file-transfer-works> machine: waiting for success: diff /var/lib/galene/groups/test.json /root/Downloads/test.json
vm-test-run-galene-file-transfer-works> machine # diff: /root/Downloads/test.json: No such file or directory
```

Not caused due to this backport PR or orginal pr to master, it was behaving like this previously.
