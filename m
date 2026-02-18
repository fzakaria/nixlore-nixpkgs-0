From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 23.1.14 -> 25.4.2
Date: Wed, 18 Feb 2026 22:05:06 +0000
Message-ID: <477037.rc2824684313@nixpkgs.nixlore.dev>
In-Reply-To: <477037.patch.903ad845beba@nixpkgs.nixlore.dev>
References: <477037@nixpkgs.nixlore.dev> <477037.patch.903ad845beba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477037#discussion_r2824684313
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockroachdb/package.nix b/pkgs/by-name/co/cockroachdb/package.nix

```suggestion
license = lib.licenses.cockroachdb-license;
```

Looks like the CockroachDB license has changed in 2024:

* https://www.cockroachlabs.com/blog/enterprise-license-announcement/
* https://www.cockroachlabs.com/cockroachdb-software-license/
