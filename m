From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMix: default to removing target config
Date: Tue, 05 Aug 2025 17:22:40 +0000
Message-ID: <430275.r3089109039@nixpkgs.nixlore.dev>
In-Reply-To: <430275@nixpkgs.nixlore.dev>
References: <430275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430275#pullrequestreview-3089109039
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
𑁱 nom build -f . mobilizon.tests pleroma.tests --argstr system x86_64-linux --print-out-paths
/nix/store/8bk9p17ay5nfmlw0njhds5m14rqrkysf-vm-test-run-mobilizon
/nix/store/wg87k3v41ygpyk2mprqya3i7rdpvryh4-vm-test-run-pleroma
```

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
