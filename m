From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Wed, 24 Dec 2025 16:18:02 +0000
Message-ID: <459254.c3690185955@nixpkgs.nixlore.dev>
In-Reply-To: <459254@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#issuecomment-3690185955
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an interesting case. This package doesn't have composer.lock as it doesn't have any external dependencies.

In this case we shouldn't fail, but we do.

```
No composer.lock file present. Updating dependencies to latest instead of installing from lock
```

This is definitely a regression.
