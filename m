From: "JohnFlowerful" <JohnFlowerful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchNpmDeps may need some fixes for nodejs 24
Date: Mon, 23 Feb 2026 02:00:20 +0000
Message-ID: <474535.c3942151357@nixpkgs.nixlore.dev>
In-Reply-To: <474535@nixpkgs.nixlore.dev>
References: <474535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474535#issuecomment-3942151357
X-GitHub-Login: JohnFlowerful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was a problem with dependency resolution. It was fixed with npm version 11.10.1: https://github.com/npm/cli/pull/8981
