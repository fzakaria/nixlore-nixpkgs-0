From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gum: fix reproducibility
Date: Thu, 10 Dec 2026 09:02:07 +0000
Message-ID: <600241.r6276703371@nixpkgs.nixlore.dev>
In-Reply-To: <600241@nixpkgs.nixlore.dev>
References: <600241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600241#pullrequestreview-6276703371
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
$ nix-build -A gum
...
/nix/store/vs497j9zb9zv4i4dsx2cnylmyfayza3k-gum-2.0.2
$ nix-build -A gum --check
...
/nix/store/vs497j9zb9zv4i4dsx2cnylmyfayza3k-gum-2.0.2
```

Reviewed-by: thetayloredman <thetayloredman@users.noreply.github.com>
