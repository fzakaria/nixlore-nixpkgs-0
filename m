From: "shirok1" <shirok1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.62.1 -> 2.63.1
Date: Mon, 25 May 2026 03:20:53 +0000
Message-ID: <519824.c4531221849@nixpkgs.nixlore.dev>
In-Reply-To: <519824@nixpkgs.nixlore.dev>
References: <519824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519824#issuecomment-4531221849
X-GitHub-Login: shirok1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that `enlightenmentSupport` will introduce a runtime derivation dependency on `efl` (and its own deps), not build-only as the upstream changelog says:

```
# 2.63.0

Changes:
* Introduces a new **build-only** dependency, `libefl`, for querying the Enlightenment window manager configuration:
```
