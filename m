From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.steampy: init at 1.2.1
Date: Mon, 16 Feb 2026 19:14:32 +0000
Message-ID: <490823.rc2813758155@nixpkgs.nixlore.dev>
In-Reply-To: <490823.r3810182739@nixpkgs.nixlore.dev>
References: <490823@nixpkgs.nixlore.dev> <490823.r3810182739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490823#discussion_r2813758155
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steampy/package.nix b/pkgs/by-name/st/steampy/package.nix

```suggestion
  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
```
or you can leave the with out. up to you.
