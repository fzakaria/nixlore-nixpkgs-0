From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdrive: init at 3.8.1.4
Date: Tue, 24 Mar 2026 21:15:35 +0000
Message-ID: <483592.r4002327454@nixpkgs.nixlore.dev>
In-Reply-To: <483592@nixpkgs.nixlore.dev>
References: <483592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483592#pullrequestreview-4002327454
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
[nix-shell:~/.cache/nixpkgs-review/pr-483592]$ kDrive
kDrive server starting
sentry_init returned 1
kDrive server initialization error: Unable to initialize ParmsDb.

[nix-shell:~/.cache/nixpkgs-review/pr-483592]$
```

The program builds well but doesn't start after that...
