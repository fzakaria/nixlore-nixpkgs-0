From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python: performance cleanups
Date: Tue, 24 Nov 2026 22:20:39 +0000
Message-ID: <592689.c7146112565@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689#issuecomment-7146112565
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI finally happy. The eval summary shows `nixStatic ` and `lixStatic` as being removed - but they evaluate fine locally, so not sure what's going on. `nixops_unstable_full` also already fails prior to this PR, so rebuilds are simply churn.
