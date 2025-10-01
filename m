From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fix the buildEnv if extensionName is not present for an extension
Date: Wed, 01 Oct 2025 10:20:19 +0000
Message-ID: <447422.r3288448055@nixpkgs.nixlore.dev>
In-Reply-To: <447422@nixpkgs.nixlore.dev>
References: <447422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447422#pullrequestreview-3288448055
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This sounds like a hacky way to work around a packaging bug to me.

Also, `buildPecl` is already setting `extensionName` to `pname` already by default?
