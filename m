From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poppler: 25.10.0 -> 26.06.0
Date: Sat, 20 Jun 2026 15:10:03 +0000
Message-ID: <521663.rc3446770561@nixpkgs.nixlore.dev>
In-Reply-To: <521663.patch.16c279185693@nixpkgs.nixlore.dev>
References: <521663@nixpkgs.nixlore.dev> <521663.patch.16c279185693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521663#discussion_r3446770561
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix

```suggestion
  version = "26.06.0"; # beware: updates often break cups-filters build, check scribus too!
```
fixes CVE-2026-10118
