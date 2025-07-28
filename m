From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eigenwallet: Does not start
Date: Mon, 28 Jul 2025 06:29:44 +0000
Message-ID: <428903.c3125723611@nixpkgs.nixlore.dev>
In-Reply-To: <428903@nixpkgs.nixlore.dev>
References: <428903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428903#issuecomment-3125723611
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Colecf I've file a PR to fix this problem. For now, if you want a workaround, you can just put this anywhere in your NixOS config.

```nix
programs.nix-ld.enable = true;
programs.nix-ld.libraries = [ ];
```
