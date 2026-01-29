From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: connman: Segmentation fault when running `connmanctl` interactively
Date: Thu, 29 Jan 2026 16:19:39 +0000
Message-ID: <480215.c3818730071@nixpkgs.nixlore.dev>
In-Reply-To: <480215@nixpkgs.nixlore.dev>
References: <480215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480215#issuecomment-3818730071
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that **invoking `connmanctl` with an additional argument works**.

For example one can execute

```shell
connmanctl scan wifi
connmanctl state
```

without issues.

The segfault happens only when `connmanctl` is run without arguments i.e. in *interactive* mode.
