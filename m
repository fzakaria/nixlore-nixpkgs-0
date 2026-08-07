From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package groff does not include pdfroff
Date: Fri, 07 Aug 2026 10:03:55 +0000
Message-ID: <461558.c5215631293@nixpkgs.nixlore.dev>
In-Reply-To: <461558@nixpkgs.nixlore.dev>
References: <461558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461558#issuecomment-5215631293
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @eclairevoyant, here is the result of your commands with nixpkgs@dd4937b2d8e488b58b37eaa3dfe1e02ab2cdc67c (master from a few days ago):

```
❯ nix shell nixpkgs#groff

❯ pdfroff --version
bash: pdfroff: command not found
```

Should the issue be reopened or a new issue be created?
