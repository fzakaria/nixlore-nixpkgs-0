From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: wrap in an FHS environment to fix the embedded bun
Date: Tue, 04 Aug 2026 08:24:10 +0000
Message-ID: <545426.c5176442774@nixpkgs.nixlore.dev>
In-Reply-To: <545426@nixpkgs.nixlore.dev>
References: <545426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545426#issuecomment-5176442774
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
delta <(curl 'https://raw.githubusercontent.com/nixos/nixpkgs/master/pkgs/by-name/ki/kiro-cli/package.nix') <(curl 'https://raw.githubusercontent.com/philipmw/nixpkgs/kiro-wrap/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix')
```
or
```
diff -u <(curl 'https://raw.githubusercontent.com/nixos/nixpkgs/master/pkgs/by-name/ki/kiro-cli/package.nix') <(curl 'https://raw.githubusercontent.com/philipmw/nixpkgs/kiro-wrap/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix')
```
reveals a version downgrade, please address that
