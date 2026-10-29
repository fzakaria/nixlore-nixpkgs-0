From: "DocBrown101" <DocBrown101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Window is empty
Date: Thu, 29 Oct 2026 06:42:25 +0000
Message-ID: <578970.c6489872562@nixpkgs.nixlore.dev>
In-Reply-To: <578970@nixpkgs.nixlore.dev>
References: <578970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578970#issuecomment-6489872562
X-GitHub-Login: DocBrown101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably a better workaround:

`(pkgs.obsidian.override {
            electron = pkgs.electron_43-bin;
          })`
