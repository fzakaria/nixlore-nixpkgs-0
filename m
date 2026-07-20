From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.android-backup: migrate to pyproject, use tag
Date: Mon, 20 Jul 2026 20:01:12 +0000
Message-ID: <543930.rc3617181872@nixpkgs.nixlore.dev>
In-Reply-To: <543930.patch.825561a0dc05@nixpkgs.nixlore.dev>
References: <543930@nixpkgs.nixlore.dev> <543930.patch.825561a0dc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543930#discussion_r3617181872
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/android-backup/default.nix b/pkgs/development/python-modules/android-backup/default.nix

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];

  enabledTestPaths = [ "android_backup/tests/__main__.py" ];

```
