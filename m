From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm_1_7: 1.7.3 -> 1.7.4
Date: Mon, 13 Oct 2025 15:29:35 +0000
Message-ID: <451679.c3397996968@nixpkgs.nixlore.dev>
In-Reply-To: <451679@nixpkgs.nixlore.dev>
References: <451679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451679#issuecomment-3397996968
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are the actual tests:
```
𑁱 nom build -f . kanidm_1_7.tests --print-out-paths
Finished at 11:29:15 after 10s
/nix/store/2ww0n6c4iwdf14isb2rr1cidd0bard7h-vm-test-run-kanidm-1.7.4
/nix/store/8mz977y845msmw3rmdi1r5nqwfs9mbk6-vm-test-run-kanidm-provisioning-1.7.4
```
