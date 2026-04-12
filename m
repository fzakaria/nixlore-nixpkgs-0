From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelogin-oidc: 1.35.2 -> 1.36.0
Date: Sun, 12 Apr 2026 12:07:13 +0000
Message-ID: <509200.c4231470480@nixpkgs.nixlore.dev>
In-Reply-To: <509200@nixpkgs.nixlore.dev>
References: <509200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509200#issuecomment-4231470480
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that there are two packages for the same software.

- kubectl-oidc-login (added in #487744)
- kubelogin-oidc (this package, added in #118694)

We should drop one of them. Given that the newer kubectl-oidc-login hasn't been ever included in a release, it should be less breaking to remove it & we can avoid having to maintain an alias for future releases if we want to avoid breakages. If we are going to remove kubectl-oidc-login, we should do it before the 26.05 branch-off.

Pinging I think relevant folks:

- @malteneuss (kubectl-oidc-login maintainer)
- @SuperSandro2000 (merger)
- @benley (other kubelogin-oidc maintainer)
