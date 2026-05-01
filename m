From: "Himura2la" <Himura2la@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocenaudio: update package hash
Date: Fri, 01 May 2026 15:50:46 +0000
Message-ID: <504102.c4360166245@nixpkgs.nixlore.dev>
In-Reply-To: <504102@nixpkgs.nixlore.dev>
References: <504102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504102#issuecomment-4360166245
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build it locally only after adding 
```nix
  autoPatchelfIgnoreMissingDeps = [
    "libqtocenai.so.*"
    "libqtocencore.so.*"
  ];
```

maybe it's required? (it works fine)
