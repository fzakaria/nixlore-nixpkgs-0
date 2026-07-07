From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_22.libclc: fix eval + build
Date: Tue, 07 Jul 2026 13:32:59 +0000
Message-ID: <535109.c4904373537@nixpkgs.nixlore.dev>
In-Reply-To: <535109@nixpkgs.nixlore.dev>
References: <535109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535109#issuecomment-4904373537
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like 26.05 is affected by the same issue, and this seems eligible for a backport IMO as it's only adding new versions, fixes for versions that were broken, and a nonbreaking patch to SPIRV headers to support the newly required features. It also appears to have been proven nonbreaking from what I've seen in the current staging-next iteration, so I'll propose it for a backport.
