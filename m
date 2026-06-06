From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stirling-pdf: Proprietary features and login seem to be enabled
Date: Sat, 06 Jun 2026 08:56:03 +0000
Message-ID: <515792.c4638030693@nixpkgs.nixlore.dev>
In-Reply-To: <515792@nixpkgs.nixlore.dev>
References: <515792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515792#issuecomment-4638030693
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set `services.stirling-pdf.package = pkgs.stirling-pdf.override { withAdditionalFeatures = false; };`
It will rebuild the pacakge on your machine, since it's never been built by Hydra (the CI)
