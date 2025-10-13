From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2: building takes forever
Date: Mon, 13 Oct 2025 09:08:51 +0000
Message-ID: <450617.c3396549768@nixpkgs.nixlore.dev>
In-Reply-To: <450617@nixpkgs.nixlore.dev>
References: <450617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450617#issuecomment-3396549768
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you are on linux, then we just most likely waiting for hydra to catch up
```
kirillvr@hagi:~/nixpkgs]$ git show
commit c6415817a9d95ce0a6d04af80a4b1f181b87a32c (HEAD -> master, origin/master, origin/HEAD)
Merge: 557f25ca1837 2ac870b95e5b
Author: Fernando Rodrigues <alpha@sigmasquadron.net>
Date:   Mon Oct 13 08:57:20 2025 +0000

    freetube: 0.23.9 -> 0.23.10 (#451583)


[kirillvr@hagi:~/nixpkgs]$ nix-build -A awscli2
/nix/store/6gm80073h4id6knkh3j23jm7qhr029lb-awscli2-2.31.11
```
