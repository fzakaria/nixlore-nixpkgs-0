From: "quasi-coherent" <quasi-coherent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: let the kubectl package win $out/bin/kubectl
Date: Thu, 03 Dec 2026 14:39:55 +0000
Message-ID: <555289.c7381824978@nixpkgs.nixlore.dev>
In-Reply-To: <555289@nixpkgs.nixlore.dev>
References: <555289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555289#issuecomment-7381824978
X-GitHub-Login: quasi-coherent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I acknowledge that removing the symlink would be a "breaking" change.  I was wondering more rhetorically if there were more people out there who hit this issue than would be affected by the cause of the issue being removed to begin with.  

The fact remains though, that `minikube` offers `kubectl` as a subcommand for running `kubectl` against minikube, and so the decision to symlink `kubectl` to that subcommand seems irregular.  It means that the nixpkgs version has an unexpected, idiosyncratic difference from the tool it's purporting to install.  Isn't that one of the celebrated benefits of nix, being able have minikube depend on and use whatever `kubectl` it desires without that conflicting with any other `kubectl` that might exist?
