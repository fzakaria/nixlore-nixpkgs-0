From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Sun, 12 Oct 2025 18:40:44 +0000
Message-ID: <447847.c3395209263@nixpkgs.nixlore.dev>
In-Reply-To: <447847@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#issuecomment-3395209263
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  with spec.bootstrap = true the helm-install pods can also access that service via localhost.

In a cluster with multiple server nodes this only works if all servers have the same static chart content (which is also recommended in https://github.com/rancher/rke2/issues/224#issuecomment-794210340). We should document that for rke2 it's in the users responsibility to ensure that chart content is synchronized between all server nodes.
