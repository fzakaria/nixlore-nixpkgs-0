From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: per arch derivation
Date: Mon, 18 Aug 2025 21:41:01 +0000
Message-ID: <434672.r3130059626@nixpkgs.nixlore.dev>
In-Reply-To: <434672@nixpkgs.nixlore.dev>
References: <434672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434672#pullrequestreview-3130059626
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please update meta.platforms too, you can use builtins.attrNames to avoid repeating the list of supported platforms.
