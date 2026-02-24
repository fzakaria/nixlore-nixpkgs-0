From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-cli: resolve module failure and remove myself from maintainers
Date: Tue, 24 Feb 2026 20:03:03 +0000
Message-ID: <493501.c3954428308@nixpkgs.nixlore.dev>
In-Reply-To: <493501@nixpkgs.nixlore.dev>
References: <493501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493501#issuecomment-3954428308
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
    # Remove extra files
    rm -rf $out/lib/packages/app-cli/{app/*.test.ts,*.md,.*ignore,tests/,tools/,*.js,tsconfig.json,*.sh}
    mv $out/lib/packages/app-cli/package.json $out/lib/packages/app-cli/app
```

This seems to fix the error (though it shows 3.5.0 instead of 3.5.1 because the version in package.json does not match the git tag).
