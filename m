From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildNpmPackage,fetchNpmDeps: customization/override improvements
Date: Wed, 29 Jul 2026 18:07:33 +0000
Message-ID: <547157.c5121726409@nixpkgs.nixlore.dev>
In-Reply-To: <547157@nixpkgs.nixlore.dev>
References: <547157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547157#issuecomment-5121726409
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two rebuilds are caused due to those utilizing overrides before. The difference seems to be that now the overridden pnames are passed to npmDeps as well.
