From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pi-coding-agent: init at 0.58.3
Date: Tue, 10 Mar 2026 22:04:01 +0000
Message-ID: <486230.rc2914732991@nixpkgs.nixlore.dev>
In-Reply-To: <486230.patch.8690f4bc167e@nixpkgs.nixlore.dev>
References: <486230@nixpkgs.nixlore.dev> <486230.patch.8690f4bc167e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486230#discussion_r2914732991
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix

```suggestion
  postFixup = "wrapProgram $out/bin/pi --prefix PATH : ${lib.makeBinPath [ ripgrep ]}";

```
