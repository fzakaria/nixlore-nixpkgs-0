From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atomgit-cli: 0.6.0 -> 0.7.1
Date: Sun, 09 Aug 2026 06:10:51 +0000
Message-ID: <550697.c5230090899@nixpkgs.nixlore.dev>
In-Reply-To: <550697@nixpkgs.nixlore.dev>
References: <550697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550697#issuecomment-5230090899
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have run it, it has successfully detected the upstream v0.7.0 tag and updated the package version and source hash. The update completed successfully.

i ran with 
```
nix-shell maintainers/scripts/update.nix \
  --argstr package atomgit-cli \
  --arg skip-prompt true \
  --arg keep-going true
```
