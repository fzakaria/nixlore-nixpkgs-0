From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scryer: init at 0.17.2
Date: Thu, 27 Aug 2026 10:04:58 +0000
Message-ID: <546327.c5437455048@nixpkgs.nixlore.dev>
In-Reply-To: <546327@nixpkgs.nixlore.dev>
References: <546327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546327#issuecomment-5437455048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or we rather just remove the codegen 1? https://github.com/scryer-media/scryer/blob/main/Cargo.toml#L91-L92

If we set debug profile for the check phase we compile all crates twice which is also not nice.
