From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Wed, 17 Jun 2026 22:17:31 +0000
Message-ID: <532586.rc3431796386@nixpkgs.nixlore.dev>
In-Reply-To: <532586.patch.b3ff8ae0f8b3@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev> <532586.patch.b3ff8ae0f8b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#discussion_r3431796386
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sure/package.nix b/pkgs/by-name/su/sure/package.nix

```suggestion
echo "${lib.removePrefix "v" version}" > $out/.sure-version
```

~~Haven't tested this yet, but worth an attempt.~~ I'll gladly test more tomorrow.
