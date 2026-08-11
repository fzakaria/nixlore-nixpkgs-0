From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undertalemodcli: init at 0.9.1.2
Date: Tue, 11 Aug 2026 23:50:23 +0000
Message-ID: <492872.rc3762572683@nixpkgs.nixlore.dev>
In-Reply-To: <492872.patch.2d0d6fdff39e@nixpkgs.nixlore.dev>
References: <492872@nixpkgs.nixlore.dev> <492872.patch.2d0d6fdff39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492872#discussion_r3762572683
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undertalemodcli/package.nix b/pkgs/by-name/un/undertalemodcli/package.nix

I think this attribute might be deprecated. I looked through the repo to find out if they specified that you could choose a later gpl, but I didn't find anything apart from the license file, so I think the default is to fall back to assuming it's GPL3 only.

```suggestion
    license = lib.licenses.gpl3Only;
```
