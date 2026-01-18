From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lynis: Package version (3.1.6) doesnt match actual program version (3.1.5)
Date: Sun, 18 Jan 2026 16:13:10 +0000
Message-ID: <481309.c3765450881@nixpkgs.nixlore.dev>
In-Reply-To: <481309@nixpkgs.nixlore.dev>
References: <481309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481309#issuecomment-3765450881
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce, but it seems like this is only an issue with the "new" cli of which I don't know enough to be helpful.

```sh
$ nix-shell -p lynis
this path will be fetched (0.21 MiB download, 1.55 MiB unpacked):
  /nix/store/qjrr91indypyw712lcgbqm33f6510x3z-lynis-3.1.6
copying path '/nix/store/qjrr91indypyw712lcgbqm33f6510x3z-lynis-3.1.6' from 'https://cache.nixos.org'...

[nix-shell:~]$ lynis --version
3.1.6
```

*Edit: the difference seems to be that the old cli was using nixpkgs 25.11 and the new cli was using unstable.*
