From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygls: pin at 1.3.1, init at 2.0.0a1
Date: Tue, 26 Aug 2025 13:48:32 +0000
Message-ID: <436449.c3224258570@nixpkgs.nixlore.dev>
In-Reply-To: <436449@nixpkgs.nixlore.dev>
References: <436449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436449#issuecomment-3224258570
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most users of pygls would break if pygls updated. However, seeing as `lsp-tree-sitter` was already broken too (see https://github.com/NixOS/nixpkgs/pull/435923), we might want to bump pygls anyways
