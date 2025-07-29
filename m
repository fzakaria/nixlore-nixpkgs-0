From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Tue, 29 Jul 2025 05:02:56 +0000
Message-ID: <425607.r3065461719@nixpkgs.nixlore.dev>
In-Reply-To: <425607@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#pullrequestreview-3065461719
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am unable to run on my Macbook M1 ("aarch64-linux" via Asahi). VSCodium executes correctly so this isn't an asahi quirk on my end. 

```
/nix/store/f914arnv5z40glfrn0v5xrd7g8zd9597-kiro-0.1.25/bin/.kiro-wrapped: line 63: /nix/store/f914arnv5z40glfrn0v5xrd7g8zd9597-kiro-0.1.25/lib/kiro/kiro: cannot execute binary file: Exec format error
```

```
aarch64-linux = sources.x86_64-linux; # "universal" package
```

I also don't understand what this means. If aarch64-linux isn't supported or we aren't confident that it is, then it shouldn't be listed. Same goes for darwin as well.
