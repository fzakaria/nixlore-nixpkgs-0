From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.7.6 -> 3.8.1
Date: Sat, 29 Nov 2025 09:44:52 +0000
Message-ID: <466019.c3591514309@nixpkgs.nixlore.dev>
In-Reply-To: <466019@nixpkgs.nixlore.dev>
References: <466019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466019#issuecomment-3591514309
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Terracotta files have update too
```
diff -s \
    $(nix build .#hmcl.macOSProviderJava --no-link --print-out-paths) \
    <(curl -sL $(nix eval --raw .#hmcl.macOSProviderJava.url))
diff -s \
    $(nix build .#hmcl.terracottaNativeJava --no-link --print-out-paths) \
    <(curl -sL $(nix eval --raw .#hmcl.terracottaNativeJava.url))
```
They are seem to be the same?
