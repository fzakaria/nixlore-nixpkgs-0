From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: 0.12.6 -> 0.12.7
Date: Tue, 08 Dec 2026 18:16:06 +0000
Message-ID: <599474.rc4845497821@nixpkgs.nixlore.dev>
In-Reply-To: <599474.patch.0818eea2b7cd@nixpkgs.nixlore.dev>
References: <599474@nixpkgs.nixlore.dev> <599474.patch.0818eea2b7cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599474#discussion_r4845497821
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaynotificationcenter/package.nix b/pkgs/by-name/sw/swaynotificationcenter/package.nix

```suggestion
```

There is a `CONFIG_PATH` now: https://github.com/ErikReider/SwayNotificationCenter/compare/v0.12.6...v0.12.7#diff-b3cc69051194ed8c4f796b2668455ccdf029789e8d423c2bffd792237bfa9050

Curiously how this was not a `--replace-fail` yet.
