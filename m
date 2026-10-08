From: "ravi-arnan" <ravi-arnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minikube: installs $out/bin/kubectl symlink, breaking buildEnv when kubectl is also installed
Date: Thu, 08 Oct 2026 07:18:35 +0000
Message-ID: <551845.c6054739000@nixpkgs.nixlore.dev>
In-Reply-To: <551845@nixpkgs.nixlore.dev>
References: <551845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551845#issuecomment-6054739000
X-GitHub-Login: ravi-arnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to hear it reproduces through the unstable channel too -- same collision, different entry point.

The PR is #555289. It is `meta`-only, so there is nothing to rebuild, and it has had no reviewer since 08-22. Watching that one is the only thing to follow; nothing is needed from you.
