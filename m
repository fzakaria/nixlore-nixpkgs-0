From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/rke2: add manifests deployment support
Date: Tue, 30 Sep 2025 14:18:50 +0000
Message-ID: <445117.c3352432247@nixpkgs.nixlore.dev>
In-Reply-To: <445117@nixpkgs.nixlore.dev>
References: <445117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445117#issuecomment-3352432247
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR with support for this here: https://github.com/NixOS/nixpkgs/pull/401080. It works very similar to the k3s module and provides a `manifests` and a `images` option.

Unfortunately, this hasn't received a lot of attention so far. It would be great if you could try if this works for your use-case and give feedback so we maybe get this thing moving.
