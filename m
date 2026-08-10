From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undertalemodcli: init at 0.9.1.2
Date: Mon, 10 Aug 2026 22:59:29 +0000
Message-ID: <492872.rc3754052114@nixpkgs.nixlore.dev>
In-Reply-To: <492872.patch.2d0d6fdff39e@nixpkgs.nixlore.dev>
References: <492872@nixpkgs.nixlore.dev> <492872.patch.2d0d6fdff39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492872#discussion_r3754052114
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undertalemodcli/package.nix b/pkgs/by-name/un/undertalemodcli/package.nix

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

```
