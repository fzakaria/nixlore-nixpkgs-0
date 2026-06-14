From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: embedded PDF does not render
Date: Sun, 14 Jun 2026 10:23:42 +0000
Message-ID: <531596.c4701454669@nixpkgs.nixlore.dev>
In-Reply-To: <531596@nixpkgs.nixlore.dev>
References: <531596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531596#issuecomment-4701454669
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

don't no why
this home manager config is working for me (nixos-unstable)
```nix
{
  programs.qutebrowser = {
    enable = true;
    settings = {
      content = {
        pdfjs = true;
      };
    };
  };
}
```
https://github.com/user-attachments/assets/b2e93fc1-ef64-4d63-a644-c43caa05aef3
