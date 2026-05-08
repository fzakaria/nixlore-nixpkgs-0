From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Fri, 08 May 2026 16:51:23 +0000
Message-ID: <508784.c4408182032@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4408182032
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have 
```
~ ❯ nix-prefetch-url --version
nix-prefetch-url (Nix) 2.31.4
```

---

Maybe we could use `fetchzip`, which uses unpacked hash? Which is hopefully, actually stays the same. Then repack it into `tar.gz`, and import from derivation during the build?
