From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.seaborn: disable flaky test on Darwin
Date: Sun, 12 Jul 2026 17:54:55 +0000
Message-ID: <541124.rc3566812883@nixpkgs.nixlore.dev>
In-Reply-To: <541124.patch.23c12980be11@nixpkgs.nixlore.dev>
References: <541124@nixpkgs.nixlore.dev> <541124.patch.23c12980be11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541124#discussion_r3566812883
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seaborn/default.nix b/pkgs/development/python-modules/seaborn/default.nix

```suggestion
  dependencies = [
```
