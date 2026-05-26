From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scdl: 3.0.4 -> 3.0.5
Date: Tue, 26 May 2026 19:19:03 +0000
Message-ID: <523945.rc3306288230@nixpkgs.nixlore.dev>
In-Reply-To: <523945.patch.a380250e0c09@nixpkgs.nixlore.dev>
References: <523945@nixpkgs.nixlore.dev> <523945.patch.a380250e0c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523945#discussion_r3306288230
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scdl/package.nix b/pkgs/by-name/sc/scdl/package.nix

```suggestion
  ] ++ yt-dlp.optional-dependencies.curl-cffi;
```
