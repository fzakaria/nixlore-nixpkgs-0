From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chafa: enable strictDeps, enable structuredAttrs, modernize
Date: Mon, 17 Aug 2026 18:21:16 +0000
Message-ID: <553658.rc3797802756@nixpkgs.nixlore.dev>
In-Reply-To: <553658.patch.cc83da71e4ca@nixpkgs.nixlore.dev>
References: <553658@nixpkgs.nixlore.dev> <553658.patch.cc83da71e4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553658#discussion_r3797802756
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix

```suggestion
  pname = "chafa";
  
  __structuredAttrs = true;
  strictDeps = true;
```

If you don't mind, can we have them here. It's more common.
