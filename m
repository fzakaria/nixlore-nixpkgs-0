From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.mkPythonDerivation: warn if strictDeps or structuredAttrs are redundantly set to true
Date: Sun, 18 Oct 2026 12:34:48 +0000
Message-ID: <564651.c6249976245@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651#issuecomment-6249976245
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back to a small number of eval failures - I think it'll be easier to handle incoming changes that add these redundant attributes if I wait for the bulk cleanup to reach master and then put this on top of master / fix the (last) batch of issues and from that point CI should no longer allow new ones.
