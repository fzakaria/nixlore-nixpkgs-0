From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kismet: 2023-07-R2 -> 2025-09-R1 (+test fix)
Date: Wed, 29 Oct 2025 16:23:47 +0000
Message-ID: <455673.r3394587431@nixpkgs.nixlore.dev>
In-Reply-To: <455673@nixpkgs.nixlore.dev>
References: <455673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455673#pullrequestreview-3394587431
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I cant comment too much on the need for typechecking in the vmtest but its passing for me on `x86_64-linux`:

```
$ nix run .#nixosTests.kismet.driver -L
```

Reviewed-by: sarcasticadmin <sarcasticadmin@users.noreply.github.com>
