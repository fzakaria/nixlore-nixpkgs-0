From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.dc_580: fix fabricmanager hash
Date: Fri, 04 Dec 2026 11:59:40 +0000
Message-ID: <596941.r6188525696@nixpkgs.nixlore.dev>
In-Reply-To: <596941@nixpkgs.nixlore.dev>
References: <596941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596941#pullrequestreview-6188525696
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I keep forgetting that the fabricmanager uses `fetchurl`, not `fetchzip`. This was my mistake.

Reviewed-by: Kiskae <Kiskae@users.noreply.github.com>
