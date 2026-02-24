From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtproxy: init at 1-unstable-2025-11-04
Date: Tue, 24 Feb 2026 02:54:04 +0000
Message-ID: <492798.rc2844206088@nixpkgs.nixlore.dev>
In-Reply-To: <492798.patch.6f3ce14a020f@nixpkgs.nixlore.dev>
References: <492798@nixpkgs.nixlore.dev> <492798.patch.6f3ce14a020f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492798#discussion_r2844206088
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtproxy/package.nix b/pkgs/by-name/mt/mtproxy/package.nix

```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp objs/bin/mtproto-proxy $out/bin/
    runHook postInstall
  '';
```
