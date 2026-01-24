From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk-no-jcef-17: drop
Date: Sat, 24 Jan 2026 20:38:26 +0000
Message-ID: <478430.rc2724593314@nixpkgs.nixlore.dev>
In-Reply-To: <478430.patch.0363fb9c786b@nixpkgs.nixlore.dev>
References: <478430@nixpkgs.nixlore.dev> <478430.patch.0363fb9c786b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478430#discussion_r2724593314
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

```suggestion
      };
    }
    // lib.optionalAttrs config.allowAliases {
      jdk-no-jcef-17 = throw "'jdk-no-jcef-17' has been removed because it is unused in nixpkgs."; # Added 2026-01-24
    }
  );
```
