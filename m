From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Tue, 24 Feb 2026 02:02:44 +0000
Message-ID: <491086.c3948447031@nixpkgs.nixlore.dev>
In-Reply-To: <491086@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#issuecomment-3948447031
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qzylinra I've refactored into this:
```
package_dir=$(nix eval --raw --file . pana.meta.position --apply 'pos: builtins.dirOf (builtins.head (builtins.split ":" pos))');
```
And now I'm truly out of ideas. So if this is not good then just tell me what you have in mind.
