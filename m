From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 6479 -> 6670
Date: Sun, 21 Sep 2025 21:07:24 +0000
Message-ID: <445014.c3316263786@nixpkgs.nixlore.dev>
In-Reply-To: <445014@nixpkgs.nixlore.dev>
References: <445014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445014#issuecomment-3316263786
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A test defined in passthru.tests did not pass.

This is because it was defined for Linux, not just for Darwin. This should fix the issue: #445066
