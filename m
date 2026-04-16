From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: simplify postgresqlWithPackages function
Date: Thu, 16 Apr 2026 10:55:40 +0000
Message-ID: <509892.c4259460777@nixpkgs.nixlore.dev>
In-Reply-To: <509892@nixpkgs.nixlore.dev>
References: <509892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509892#issuecomment-4259460777
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I feel this goes in the wrong direction, because it couples `postgresqlWithPackages` and `generic` more. I always wanted to split up `generic.nix` into multiple files eventually, and I think this function would be a good candidate for it - it could then be `callPackage`d from `generic.nix`?
