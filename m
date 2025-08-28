From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bun: running a package with `bunx` throws error
Date: Thu, 28 Aug 2025 07:48:23 +0000
Message-ID: <437415.c3232342354@nixpkgs.nixlore.dev>
In-Reply-To: <437415@nixpkgs.nixlore.dev>
References: <437415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437415#issuecomment-3232342354
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this just the case for prettier or are other packages affected as well? I cannot reproduce it unfortunately.

This issue occurs with all packages, not just `prettier`. It also happens when using the `--bun` flag.

```sh
> bunx --bun -y @modelcontextprotocol/server-filesystem
env: ‘node’: No such file or directory
```

Interestingly, this problem only appears on my NixOS setup. On `aarch64-darwin`, everything works as expected.

For reference:
```sh
bunx --version
1.2.20
```
