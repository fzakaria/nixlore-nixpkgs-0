From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "ci: update pinned"
Date: Sat, 04 Apr 2026 20:00:54 +0000
Message-ID: <506437.c4187663412@nixpkgs.nixlore.dev>
In-Reply-To: <506437@nixpkgs.nixlore.dev>
References: <506437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506437#issuecomment-4187663412
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> warning: \. is an ill-defined escape. You can drop the \ and simply write . instead. Use --extra-deprecated-features broken-string-escape to silence this warning.
>          at /nix/store/57v21rg7rmibz0xk3w4wwjj14la0kmay-source/pkgs/by-name/mi/mimir/package.nix:42:19:
>              41|         "--version-regex"
>              42|         "mimir-(3\.[0-9.]+)"
>                |                   ^
>              43|       ];
```

Shameless plug for NixOS/nixpkgs-vet#211, which needs a review :)
