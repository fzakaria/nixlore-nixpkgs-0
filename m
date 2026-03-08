From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thruster: init at 0.1.19
Date: Sun, 08 Mar 2026 23:17:04 +0000
Message-ID: <488532.rc2902582346@nixpkgs.nixlore.dev>
In-Reply-To: <488532.patch.df7b0bc985d5@nixpkgs.nixlore.dev>
References: <488532@nixpkgs.nixlore.dev> <488532.patch.df7b0bc985d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488532#discussion_r2902582346
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thruster/package.nix b/pkgs/by-name/th/thruster/package.nix

Please add an `updateScript` to enable automatic package updates:

```suggestion

  passthru.updateScript = nix-update-script { };

```
