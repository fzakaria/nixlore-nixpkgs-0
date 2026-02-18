From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markdownlint-cli2: 0.20.0 -> 0.21.0
Date: Wed, 18 Feb 2026 20:24:31 +0000
Message-ID: <491857.rc2824295697@nixpkgs.nixlore.dev>
In-Reply-To: <491857.patch.80daab0f292c@nixpkgs.nixlore.dev>
References: <491857@nixpkgs.nixlore.dev> <491857.patch.80daab0f292c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491857#discussion_r2824295697
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markdownlint-cli2/package-lock.json b/pkgs/by-name/ma/markdownlint-cli2/package-lock.json

```
$ trivy filesystem pkgs/by-name/ma/markdownlint-cli2/package-lock.json 

Report Summary

┌───────────────────┬──────┬─────────────────┬─────────┐
│      Target       │ Type │ Vulnerabilities │ Secrets │
├───────────────────┼──────┼─────────────────┼─────────┤
│ package-lock.json │ npm  │        0        │    -    │
└───────────────────┴──────┴─────────────────┴─────────┘
Legend:
- '-': Not scanned
- '0': Clean (no security findings detected)
```
