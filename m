From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: 1.0.9-1 -> 1.0.10
Date: Thu, 14 Aug 2025 21:25:56 +0000
Message-ID: <433761.c3189915119@nixpkgs.nixlore.dev>
In-Reply-To: <433761@nixpkgs.nixlore.dev>
References: <433761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433761#issuecomment-3189915119
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm - swapped the package order, but `nix-update-script` doesn't seem to even see `v1.0.10` as a newer version:

```
nix_update.errors.VersionError: No version matched the regex. The following versions were found:
v1.0.11-pre.11
v1.0.11-pre.10
v1.0.11-pre.9
v1.0.11-pre.8
v1.0.11-pre.7
v1.0.11-pre.6
v1.0.11-pre.5
v1.0.11-pre.3
v1.0.11-pre.2
v1.0.11-pre.1
```

Maybe it's only fetching the first page of releases? Or only grabbing releases from the last month?
