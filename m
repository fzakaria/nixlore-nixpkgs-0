From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lessc: 4.2.2 -> 4.6.3
Date: Sun, 05 Apr 2026 04:53:52 +0000
Message-ID: <490440.rc3036407075@nixpkgs.nixlore.dev>
In-Reply-To: <490440.patch.fd419db8f863@nixpkgs.nixlore.dev>
References: <490440@nixpkgs.nixlore.dev> <490440.patch.fd419db8f863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490440#discussion_r3036407075
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lessc/package.nix b/pkgs/by-name/le/lessc/package.nix

would be nice to add the changelog to meta

```suggestion
    homepage = "https://github.com/less/less.js";
    changelog = "https://github.com/less/less.js/blob/$[finalAttrs.src.tag}/CHANGELOG.md";
```
