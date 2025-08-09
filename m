From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add all meta-test
Date: Sat, 09 Aug 2025 17:17:19 +0000
Message-ID: <431498.r3103157923@nixpkgs.nixlore.dev>
In-Reply-To: <431498@nixpkgs.nixlore.dev>
References: <431498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431498#pullrequestreview-3103157923
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```
❯ git lg -1
* 3d304d9b42aa - (HEAD -> k3s-tests) k3s: add all meta-test (3 days ago) <superherointj> [N]

❯ nix build .#k3s.passthru.tests.all
 <Blank Final Output>
❯ echo $status
0

❯ nix build .#k3s_1_30.passthru.tests.all
 <Blank Final Output>
❯ echo $status
0

❯ nix build .#k3s_1_31.passthru.tests.all
 <Blank Final Output>
❯ echo $status
0

❯ nix build .#k3s_1_32.passthru.tests.all
 <Blank Final Output>
❯ echo $status
0

❯ nix build .#k3s_1_33.passthru.tests.all
 <Blank Final Output>
❯ echo $status
0

# Made a change to a test expectation to make it fail
❯ nix build .#k3s_1_33.passthru.tests.all
warning: Git tree '/home/user/workspace/nixpkgs' is dirty
error: builder for '/nix/store/kg5428fh0jpccw51nnsrj3hhqkk7ky7i-vm-test-run-k3s-1.33.3+k3s1-single-node.drv' failed with exit code 1;
.... <STACK TRACE>
❯ echo $status
1
```

Reviewed-by: wrmilling <wrmilling@users.noreply.github.com>
