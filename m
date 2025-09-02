From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] k3s: update all packages
Date: Tue, 02 Sep 2025 11:21:03 +0000
Message-ID: <439288.c3244907169@nixpkgs.nixlore.dev>
In-Reply-To: <439288@nixpkgs.nixlore.dev>
References: <439288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439288#issuecomment-3244907169
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix build .#k3s.passthru.tests.single-node

https://github.com/user-attachments/assets/16438762-68c9-443d-93e4-d05b3b4d229a

I'm seeing this error:
> Failed to process config: lstat /var/lib/rancher/k3s/server/manifests: no such file or directory

`k3s.passthru.tests.multi-node` also errors.

(I need to leave, I haven't looked deeper into issue. So consider this an early report.)
