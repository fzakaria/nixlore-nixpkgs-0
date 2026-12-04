From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-card: expand-root-partition - rely directly upon the kernel
Date: Fri, 04 Dec 2026 11:31:32 +0000
Message-ID: <590509.c7410212669@nixpkgs.nixlore.dev>
In-Reply-To: <590509@nixpkgs.nixlore.dev>
References: <590509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590509#issuecomment-7410212669
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly a diff review. However I've been hitting an issue with lsblk returning wrongly padded data and I've confirmed that getting the partition this way would have solved it for me.

I can try it on real hardware, hopefully later today.
