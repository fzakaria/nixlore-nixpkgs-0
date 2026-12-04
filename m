From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tantivy-go: strip llvm sections to satisfy newer go linker
Date: Fri, 04 Dec 2026 11:25:29 +0000
Message-ID: <594545.c7410077608@nixpkgs.nixlore.dev>
In-Reply-To: <594545@nixpkgs.nixlore.dev>
References: <594545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594545#issuecomment-7410077608
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tantivy-go does not have a go input, so we can't do the conditional patching. I guess we should merge as is?
