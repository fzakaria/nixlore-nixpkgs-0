From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: add missing nvrtc runtime dependency
Date: Sun, 25 Jan 2026 01:52:23 +0000
Message-ID: <471394.c3795819966@nixpkgs.nixlore.dev>
In-Reply-To: <471394@nixpkgs.nixlore.dev>
References: <471394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471394#issuecomment-3795819966
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated to simply add it to the runpath instead of setting runpath. i can confirm this fixes the issue in https://github.com/NixOS/nixpkgs/issues/461334 from my end
