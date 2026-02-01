From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Sun, 01 Feb 2026 10:04:44 +0000
Message-ID: <479811.rc2750963867@nixpkgs.nixlore.dev>
In-Reply-To: <479811.patch.2ad0526c76ba@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev> <479811.patch.2ad0526c76ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#discussion_r2750963867
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandoralauncher-unwrapped/package.nix b/pkgs/by-name/pa/pandoralauncher-unwrapped/package.nix

```suggestion
    tag = "v${finalAttrs.version}";
```

This should be `tag` now instead of `rev` :)
