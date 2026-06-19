From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Fri, 19 Jun 2026 21:22:50 +0000
Message-ID: <515601.rc3444604114@nixpkgs.nixlore.dev>
In-Reply-To: <515601.patch.ec6a1ac48b67@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev> <515601.patch.ec6a1ac48b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#discussion_r3444604114
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnupg_25_experimental/package.nix b/pkgs/by-name/gn/gnupg_25_experimental/package.nix

```suggestion
    changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gnupg.git;a=blob;f=NEWS;hb=refs/tags/gnupg-${finalAttrs.version}";
```
