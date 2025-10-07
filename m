From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Tue, 07 Oct 2025 21:13:02 +0000
Message-ID: <447847.c3378741026@nixpkgs.nixlore.dev>
In-Reply-To: <447847@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#issuecomment-3378741026
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rorosen Should be working now, all tests are passing and I manually tested `autoDeployCharts` on my RKE2 cluster since there isn't a test for it yet. The force-pushes are a bit messy since I rebased on master, the first one has all the actual changes.
