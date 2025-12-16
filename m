From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitleaks: add gitleaks.toml configuration to package outputs
Date: Tue, 16 Dec 2025 10:56:51 +0000
Message-ID: <466763.rc2622798172@nixpkgs.nixlore.dev>
In-Reply-To: <466763.patch.2e6f5a78ea10@nixpkgs.nixlore.dev>
References: <466763@nixpkgs.nixlore.dev> <466763.patch.2e6f5a78ea10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466763#discussion_r2622798172
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitleaks/package.nix b/pkgs/by-name/gi/gitleaks/package.nix

```suggestion
    install -Dm444 config/gitleaks.toml $out/etc/gitleaks.toml
```
