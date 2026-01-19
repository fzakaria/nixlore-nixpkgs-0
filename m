From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_29: 29.1.3 -> 29.1.5
Date: Mon, 19 Jan 2026 20:19:17 +0000
Message-ID: <480825.c3769991161@nixpkgs.nixlore.dev>
In-Reply-To: <480825@nixpkgs.nixlore.dev>
References: <480825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480825#issuecomment-3769991161
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When is `containerdRev` updated? 2.2.1 has a fix I've been waiting for: [containerd/containerd#12503](https://github.com/containerd/containerd/issues/12503)

We keep the dependency versions in sync with upstream and use the same versions as defined here: https://github.com/moby/moby/tree/docker-v29.1.5/hack/dockerfile/install/

It looks like `docker-v29.2.0` will have the fix you're looking for. https://github.com/moby/moby/pull/51765
