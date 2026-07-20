From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: trurl
Date: Mon, 20 Jul 2026 19:14:22 +0000
Message-ID: <543817.c5026176375@nixpkgs.nixlore.dev>
In-Reply-To: <543817@nixpkgs.nixlore.dev>
References: <543817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543817#issuecomment-5026176375
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to this commit on master: https://github.com/NixOS/nixpkgs/commit/940ca9b84b0a7b066ee8179dce01fbe03367ab46
https://github.com/NixOS/nixpkgs/pull/534906

aka it broke when curl was updated
