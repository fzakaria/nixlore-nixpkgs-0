From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Sun, 29 Nov 2026 16:11:16 +0000
Message-ID: <595026.c7258686306@nixpkgs.nixlore.dev>
In-Reply-To: <595026@nixpkgs.nixlore.dev>
References: <595026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595026#issuecomment-7258686306
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me on latest stable (nixos-26.05 @ 2ced669bc364aaadc953d5891c0d3edb6f521a00). The download was probably just slow. What else happens when you rebuild your home-manager configuration? If nothing logs at all, the store paths that you're trying to build are probably locked. What happens when you rebuild using `-L` (shows the logs, works for both nix and home-manager)?
