From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: eval and build
Date: Fri, 10 Oct 2025 20:52:02 +0000
Message-ID: <437199.c3392280739@nixpkgs.nixlore.dev>
In-Reply-To: <437199@nixpkgs.nixlore.dev>
References: <437199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437199#issuecomment-3392280739
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're currently in a tough spot as rPackages is not built as part of trunk, and the r-updates jobset has been disabled since pre 24.11, leaving us with no CI at all. I've been running a hydra server on my own hardware for the past year so that we can still update the tree with some quality control. I'd be happy to collect any statistics on my hydra server that would help.
