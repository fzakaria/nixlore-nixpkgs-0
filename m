From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nimlsp:_0.4.6_=E2=86=92_0.4.7?=
Date: Sat, 04 Jul 2026 10:33:48 +0000
Message-ID: <537634.c4881629631@nixpkgs.nixlore.dev>
In-Reply-To: <537634@nixpkgs.nixlore.dev>
References: <537634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537634#issuecomment-4881629631
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m already using it the Nim 2.0.* in my projects.

```nix
  newer-nimlsp =
    assert lib.getVersion nimlsp == "0.4.6";
    nimlsp.overrideAttrs (old: rec {
      version = "0.4.7";

      src = fetchFromGitHub {
        owner = "PMunch";
        repo = "nimlsp";
        rev = "v${version}";
        hash = "sha256-jUNW+tukZXv41HTWP2F2BdEn7nesFXVg2TffKPWfSss=";
      };
    });
```
