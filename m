From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caringcaribou: init at 0.6
Date: Thu, 19 Feb 2026 15:43:09 +0000
Message-ID: <486665.rc2828612212@nixpkgs.nixlore.dev>
In-Reply-To: <486665.patch.9d4a74f3385a@nixpkgs.nixlore.dev>
References: <486665@nixpkgs.nixlore.dev> <486665.patch.9d4a74f3385a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486665#discussion_r2828612212
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doipclient/default.nix b/pkgs/development/python-modules/doipclient/default.nix

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
    pytest-mock
  ];
```
