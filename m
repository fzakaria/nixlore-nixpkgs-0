From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: fix build by reviving prebuilt Firefox 140 ESR
Date: Thu, 15 Oct 2026 10:17:01 +0000
Message-ID: <572466.c6189757005@nixpkgs.nixlore.dev>
In-Reply-To: <572466@nixpkgs.nixlore.dev>
References: <572466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572466#issuecomment-6189757005
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, thanks for elaborating.
For 26.05, we can move Firefox 140 to a local derivation also using a prebuilt binary release. Technically, this will be a breaking change on stable, as it requires allowing a new unfree package, but I agree.
