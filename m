From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swt: 4.34 -> 4.41
Date: Wed, 21 Jan 2026 07:41:06 +0000
Message-ID: <482179.c3776612647@nixpkgs.nixlore.dev>
In-Reply-To: <482179@nixpkgs.nixlore.dev>
References: <482179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482179#issuecomment-3776612647
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge this pr to have tuxguitar on darwin: #458083

```
❯ nix run .#tuxguitar
Libraries for platform cocoa cannot be loaded because of incompatible environment
```

Maybe need to patch isLoadable() to always return true https://github.com/eclipse-platform/eclipse.platform.swt/blob/a67b2fc2286d01facd5971d44c4f76dede6b6a97/bundles/org.eclipse.swt/Eclipse%20SWT%20PI/common/org/eclipse/swt/internal/Library.java#L194
