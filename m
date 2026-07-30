From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Thu, 30 Jul 2026 21:11:28 +0000
Message-ID: <544993.c5136310918@nixpkgs.nixlore.dev>
In-Reply-To: <544993@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#issuecomment-5136310918
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:

```
$ nix-instantiate --eval -A rocqPackages.rocqide-server.version
"dev"
```

Seems wrong, though I'm not sure if this is an actual issue or just a Rocq packaging quirk. But the `mathcomp-field.version` is `"2.5.0"`, so I'm assuming the former.
