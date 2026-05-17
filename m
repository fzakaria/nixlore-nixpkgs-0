From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pass-git-helper: 4.1.0 -> 4.3.0
Date: Sun, 17 May 2026 16:06:12 +0000
Message-ID: <521275.r4305710970@nixpkgs.nixlore.dev>
In-Reply-To: <521275@nixpkgs.nixlore.dev>
References: <521275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521275#pullrequestreview-4305710970
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would
```nix
preCheck = ''
  export HOME=$(mktemp -d)
'';
```
also work?
