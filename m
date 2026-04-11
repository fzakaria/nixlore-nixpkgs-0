From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] go_1_25: 1.25.8 -> 1.25.9
Date: Sat, 11 Apr 2026 07:31:43 +0000
Message-ID: <508811.r4093531554@nixpkgs.nixlore.dev>
In-Reply-To: <508811@nixpkgs.nixlore.dev>
References: <508811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508811#pullrequestreview-4093531554
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[nix-shell:~/git/NixOS/nixpkgs]$ gh pr checkout 508811
Updating files: 100% (30868/30868), done.
Switched to branch 'backport-508457-to-staging-25.11'
Your branch is up to date with 'upstream/backport-508457-to-staging-25.11'.
Already up to date.

[nix-shell:~/git/NixOS/nixpkgs]$ nom-build -A go_1_25
Finished at 09:29:28 after 0s
/nix/store/5x1m9h9cgmy49kalw5ddda377rg44a2b-go-1.25.9
```

`go_1_25` itself builds.

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
