From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jc303: init at 0.12.3
Date: Wed, 08 Apr 2026 09:11:12 +0000
Message-ID: <461576.rc3050324496@nixpkgs.nixlore.dev>
In-Reply-To: <461576.patch.3f3e7abb147d@nixpkgs.nixlore.dev>
References: <461576@nixpkgs.nixlore.dev> <461576.patch.3f3e7abb147d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461576#discussion_r3050324496
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jc/jc303/package.nix b/pkgs/by-name/jc/jc303/package.nix

```suggestion
  pname = "jc303";
```
name is automatically set as `$pname-$version`.
Looks good to me otherwise.
