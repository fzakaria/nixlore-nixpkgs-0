From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kcl: 0.12.3 -> 0.12.4
Date: Mon, 22 Jun 2026 11:04:00 +0000
Message-ID: <534155.rc3451704879@nixpkgs.nixlore.dev>
In-Reply-To: <534155.patch.22b2a5912313@nixpkgs.nixlore.dev>
References: <534155@nixpkgs.nixlore.dev> <534155.patch.22b2a5912313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534155#discussion_r3451704879
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix

Without that change I can't pass the check, in a new version `kcl` requires to use `run` command
```suggestion
    $out/bin/kcl run <(echo 'hello = "KCL"') | grep "hello: KCL"
```
