From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: fix C++ standard library headers in stdenv
Date: Sun, 27 Sep 2026 16:49:18 +0000
Message-ID: <567067.rc4116137195@nixpkgs.nixlore.dev>
In-Reply-To: <567067.patch.91ed2817f7ed@nixpkgs.nixlore.dev>
References: <567067@nixpkgs.nixlore.dev> <567067.patch.91ed2817f7ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567067#discussion_r4116137195
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix b/pkgs/by-name/in/intel-oneapi-toolkit/stdenv.nix

```suggestion
      langC = true;
      langCC = true;
```
