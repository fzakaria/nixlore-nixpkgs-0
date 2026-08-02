From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obscura: fix --version reporting 0.1.0 instead of the packaged release
Date: Sun, 02 Aug 2026 17:58:43 +0000
Message-ID: <547852.rc3699930899@nixpkgs.nixlore.dev>
In-Reply-To: <547852.patch.4931ada351ae@nixpkgs.nixlore.dev>
References: <547852@nixpkgs.nixlore.dev> <547852.patch.4931ada351ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547852#discussion_r3699930899
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obscura/package.nix b/pkgs/by-name/ob/obscura/package.nix

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
```
