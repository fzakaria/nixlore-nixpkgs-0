From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mwclient: 0.11.0 -> 0.11.0-unstable-2026-04-08 (and adopt)
Date: Thu, 16 Jul 2026 23:23:06 +0000
Message-ID: <542741.c4997436373@nixpkgs.nixlore.dev>
In-Reply-To: <542741@nixpkgs.nixlore.dev>
References: <542741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542741#issuecomment-4997436373
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I add a:
```
passthru.updateScript = nix-update-script {
  extraArgs = [
    "--version"
    "branch"
  ];
};
```
In a separate commit, or in the same commit as the update? (if yes, which)
