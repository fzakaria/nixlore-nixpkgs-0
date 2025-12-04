From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF/OVMF-cloud-hypervisor: Add cloud-hypervisor OVMF support for `aarch64`
Date: Thu, 04 Dec 2025 13:14:00 +0000
Message-ID: <450675.r3539956785@nixpkgs.nixlore.dev>
In-Reply-To: <450675@nixpkgs.nixlore.dev>
References: <450675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450675#pullrequestreview-3539956785
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reviewed this by comparing the diff between it and it looks reasonable.  There is now a lot of stuff duplicated (more than I realised), so it could also be worth considering a middle ground approach.  A shared generic.nix called by two different packages, for example.

That's really up to the maintainers of the OVMF package, I think.  Would they like to also benefit from generic improvements made by maintainers of the Cloud Hypervisor OVMF package, at the expense of having to make sure their own generic changes don't break CH?
