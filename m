From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spades: fix build with gcc 15
Date: Fri, 15 May 2026 18:08:32 +0000
Message-ID: <520341.rc3250049421@nixpkgs.nixlore.dev>
In-Reply-To: <520341.patch.8ff60c275dbd@nixpkgs.nixlore.dev>
References: <520341@nixpkgs.nixlore.dev> <520341.patch.8ff60c275dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520341#discussion_r3250049421
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix

```suggestion
      relative = "src";
```

Maybe a bit more readable
