From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spideroak: 7.5.0 -> 7.5.2
Date: Wed, 18 Feb 2026 20:56:51 +0000
Message-ID: <486024.rc2824417769@nixpkgs.nixlore.dev>
In-Reply-To: <486024.patch.549dfae91415@nixpkgs.nixlore.dev>
References: <486024@nixpkgs.nixlore.dev> <486024.patch.549dfae91415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486024#discussion_r2824417769
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spideroak/package.nix b/pkgs/by-name/sp/spideroak/package.nix

```suggestion
name = "SpiderOakONE-${version}-x86_64-1.tgz";
url = "https://spideroak-releases.s3.us-east-2.amazonaws.com/SpiderOakONE-${version}-x86_64-1.tgz";
```

URL should also be updated.
