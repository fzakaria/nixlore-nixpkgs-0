From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-freeze: Init at 0.2.2
Date: Tue, 28 Oct 2025 16:40:34 +0000
Message-ID: <455648.rc2470286011@nixpkgs.nixlore.dev>
In-Reply-To: <455648.patch.adaa749c2e01@nixpkgs.nixlore.dev>
References: <455648@nixpkgs.nixlore.dev> <455648.patch.adaa749c2e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455648#discussion_r2470286011
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-freeze/package.nix b/pkgs/by-name/go/go-freeze/package.nix

```suggestion
    changelog = "https://github.com/charmbracelet/freeze/releases/tag/v${finalAttrs.version}";
    mainProgram = "go-freeze";
```
