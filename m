From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle: use default CVC5
Date: Sat, 14 Mar 2026 08:24:41 +0000
Message-ID: <499566.c4060018579@nixpkgs.nixlore.dev>
In-Reply-To: <499566@nixpkgs.nixlore.dev>
References: <499566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499566#issuecomment-4060018579
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, I dont want an update to cvc5 in isabelle, this has lead to problems in the past (e.g. in proof reconstruction for sledgehammer). Either there have to be both versions in nixpkgs or we could also go back to patching the prebuilt cvc5 that isabelle ships with
