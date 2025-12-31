From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtrackcad: init at 5.3.1
Date: Wed, 31 Dec 2025 00:04:21 +0000
Message-ID: <474400.r3619760374@nixpkgs.nixlore.dev>
In-Reply-To: <474400@nixpkgs.nixlore.dev>
References: <474400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474400#pullrequestreview-3619760374
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- See https://github.com/NixOS/nixpkgs/issues/410814

GTK2 has been long EOL, and thus we shouldn't add new package that depends on it. Please look whether you can build it with an alternative library (such as gtk3).
