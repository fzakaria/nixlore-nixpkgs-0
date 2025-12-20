From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 5.2.0 -> 5.3.0
Date: Sat, 20 Dec 2025 18:46:08 +0000
Message-ID: <457476.c3678028689@nixpkgs.nixlore.dev>
In-Reply-To: <457476@nixpkgs.nixlore.dev>
References: <457476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457476#issuecomment-3678028689
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm now getting a hash mismatch, I assume from the changes in this PR:
```
error: hash mismatch in fixed-output derivation '/nix/store/jls3nczyqzplkx9j53kv1y0q280w0y4p-source.drv':
         specified: sha256-okysA35sdtvbyn90fqGbhGr2yWYAw1DBJYBBhPep6T0=
            got:    sha256-YLVfcoC8cIcCfi7R2zWXNxD4P+KIXOCL+MqFEt2Z7Tc=
error: Cannot build '/nix/store/splcb3424kjj791hmfd673q0wkwlxyxb-davis-5.3.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jcf1jhq78q1wnv7gkrmrkifrqkf14v5c-davis-5.3.0
```
