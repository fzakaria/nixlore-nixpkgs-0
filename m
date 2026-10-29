From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: build driver with kernelModuleMakeFlags
Date: Thu, 29 Oct 2026 11:54:55 +0000
Message-ID: <580470.c6495956895@nixpkgs.nixlore.dev>
In-Reply-To: <580470@nixpkgs.nixlore.dev>
References: <580470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580470#issuecomment-6495956895
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the `kernelModuleMakeFlags` aren’t getting piped through properly and the normal `modules_install` process running, there’ll be other issues. Hard‐coding kmodigest doesn’t make sense if we later move to hash‐based module verification.
