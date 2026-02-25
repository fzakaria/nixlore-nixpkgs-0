From: "myaaaaaaaaa" <myaaaaaaaaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gemini-cli-bin: include node-pty
Date: Wed, 25 Feb 2026 20:21:37 +0000
Message-ID: <494135.c3961816467@nixpkgs.nixlore.dev>
In-Reply-To: <494135@nixpkgs.nixlore.dev>
References: <494135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494135#issuecomment-3961816467
X-GitHub-Login: myaaaaaaaaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into it a bit more, it seems like lydell/node-pty would be preferable, since it's slimmer and [officially supported as an alternative optional dependency](https://github.com/google-gemini/gemini-cli/blob/4aec3cdb24ff1d7d0a04fd8d83542589232be7fd/package.json#L142-L151).

> [microsoft/node-pty is about 60 MiB. @lydell/node-pty is less than 1 MiB on macOS and Linux, and around 30 MiB on Windows](https://www.npmjs.com/package/@lydell/node-pty)
