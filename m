From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc/nixosOptionsDoc: fix baseModules cannot be empty
Date: Sat, 02 Aug 2025 17:16:39 +0000
Message-ID: <430354.c3146625876@nixpkgs.nixlore.dev>
In-Reply-To: <430354@nixpkgs.nixlore.dev>
References: <430354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430354#issuecomment-3146625876
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the second example is also broken and needs

```
{ config._module.check = false; }
```

added to the module list to work.
