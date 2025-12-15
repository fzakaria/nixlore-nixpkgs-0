From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-meta: 0.5.3 -> 25.12
Date: Mon, 15 Dec 2025 20:57:04 +0000
Message-ID: <452614.c3657575412@nixpkgs.nixlore.dev>
In-Reply-To: <452614@nixpkgs.nixlore.dev>
References: <452614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452614#issuecomment-3657575412
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
tag = "v0.${lib.versions.major version}${lib.versions.minor version}${if ((lib.length (lib.versions.splitVersion version) > 2) then lib.replaceString (lib.versions.majorMinor version) "" version else ".0"}";
```

This is a working solution that I created, would you prefer something like this instead of hardcoding the tag?
