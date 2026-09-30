From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zotero
Date: Wed, 30 Sep 2026 20:26:49 +0000
Message-ID: <568692.c5919128104@nixpkgs.nixlore.dev>
In-Reply-To: <568692@nixpkgs.nixlore.dev>
References: <568692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568692#issuecomment-5919128104
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was probably caused by dropping the Firefox ESR version Zotero is intended to run with: #567873. So we either need to fix this manually or wait for Zotero 11, whose development branch has already moved to Firefox ESR 153.
