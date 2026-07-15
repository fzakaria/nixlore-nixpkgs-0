From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betacraft-launcher-v2: init at 2.0.0-alpha.20230623
Date: Wed, 15 Jul 2026 19:33:16 +0000
Message-ID: <542334.c4984538726@nixpkgs.nixlore.dev>
In-Reply-To: <542334@nixpkgs.nixlore.dev>
References: <542334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542334#issuecomment-4984538726
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auth patch is required. We cannot log into microsoft live without it. betacraft launcher v2 is in beta (ironic play on words) but verson 1 of betacraft launcher makes hardcoded assumptions about the host, making v1 betacraft launcher not feasible for apple silicon support, and still required patches for being able to run minecraft with an appropriate jdk (crashes on the wrong architecture). 

This package, specifically tested on macOS apple silicon, auth working (without auth patch we're stuck in a broken state), and we can launch and play beta minecraft. I have not tested linux.
