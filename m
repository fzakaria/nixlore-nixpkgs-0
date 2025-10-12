From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tt-burnin: init at 0.2.4
Date: Sun, 12 Oct 2025 07:09:30 +0000
Message-ID: <444750.rc2423373929@nixpkgs.nixlore.dev>
In-Reply-To: <444750.patch.c71ea32e11c3@nixpkgs.nixlore.dev>
References: <444750@nixpkgs.nixlore.dev> <444750.patch.c71ea32e11c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444750#discussion_r2423373929
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-burnin/package.nix b/pkgs/by-name/tt/tt-burnin/package.nix

```suggestion
  nativeCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = "--version";
```
Can you give this a try please?
