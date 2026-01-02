From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/fish: test nixos-env-preinit.fish
Date: Fri, 02 Jan 2026 14:09:52 +0000
Message-ID: <476081.r3623193107@nixpkgs.nixlore.dev>
In-Reply-To: <476081@nixpkgs.nixlore.dev>
References: <476081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476081#pullrequestreview-3623193107
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! 

Would be interesting to see some of the user-facing options get fully tested, but this is an improvement on its own.

```
𑁱 nom build -f . nixosTests.fish --print-out-paths
Finished at 09:07:48 after 4s
/nix/store/j61hxqj0hir4v8qrhlw9awqyhfxna27r-vm-test-run-fish
```

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
