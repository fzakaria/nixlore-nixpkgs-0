From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textual: 6.2.1 -> 6.3.0
Date: Sat, 11 Oct 2025 19:27:59 +0000
Message-ID: <450985.rc2423101840@nixpkgs.nixlore.dev>
In-Reply-To: <450985.patch.93b2b67e3b27@nixpkgs.nixlore.dev>
References: <450985@nixpkgs.nixlore.dev> <450985.patch.93b2b67e3b27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450985#discussion_r2423101840
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix

```suggestion
  ++ markdown-it-py.optional-dependencies.linkify;
  
  pythonRelaxDeps = [
    "rich"
  ];
```
