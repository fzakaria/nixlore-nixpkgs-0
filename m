From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: refactor and move to pkgs/by-name
Date: Tue, 10 Feb 2026 17:39:08 +0000
Message-ID: <486114.rc2789351516@nixpkgs.nixlore.dev>
In-Reply-To: <486114.patch.6d8153dc0370@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev> <486114.patch.6d8153dc0370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114#discussion_r2789351516
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polaris/package.nix b/pkgs/by-name/po/polaris/package.nix

```suggestion
    tag = finalAttrs.version;
```
