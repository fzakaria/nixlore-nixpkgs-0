From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Sat, 20 Dec 2025 16:15:52 +0000
Message-ID: <441161.c3677930951@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#issuecomment-3677930951
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can test for that e.g. by
```bash
nix eval --option allow-import-from-derivation false -f. nixosTests.gitlab.runner.drvPath
```

I don't know if you'll be able to fix that very fast.  Maybe it will be best to just revert all those changes for now (and retry after it's been all fixed).  I mean, it feels unfair to delay everyone else's changes because of this PR.
