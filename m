From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Mon, 02 Feb 2026 18:03:55 +0000
Message-ID: <444217.c3836814694@nixpkgs.nixlore.dev>
In-Reply-To: <444217@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#issuecomment-3836814694
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may have been off-topic here, but have you tried [nix-diff](https://github.com/Gabriella439/nix-diff)?

```shell
nix-diff /nix/store/2z49xd7b993h6qx71y335zr0s3l5klrp-electron-38.8.0 "$(nix-instantiate -A electron)"
```
