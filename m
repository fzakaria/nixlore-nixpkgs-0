From: "rub-br" <rub-br@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: build driver with kernelModuleMakeFlags
Date: Fri, 30 Oct 2026 09:30:05 +0000
Message-ID: <580470.c6519511787@nixpkgs.nixlore.dev>
In-Reply-To: <580470@nixpkgs.nixlore.dev>
References: <580470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580470#issuecomment-6519511787
X-GitHub-Login: rub-br
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hard‐coding kmodigest doesn’t make sense if we later move to hash‐based module verification.

I have passed in the optional  `kernelModuleMakeFlags` and added the signing to the `install_driver` flag
