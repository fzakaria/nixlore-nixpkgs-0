From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gguf: 9967 -> 10069
Date: Fri, 24 Jul 2026 21:00:16 +0000
Message-ID: <543759.c5074360880@nixpkgs.nixlore.dev>
In-Reply-To: <543759@nixpkgs.nixlore.dev>
References: <543759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543759#issuecomment-5074360880
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error for reference
```
The 'gguf' derivation has version '10069' but .dist-info/METADATA specifies version '0.19.0'.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
```
