From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: set pname and version
Date: Thu, 12 Feb 2026 15:30:22 +0000
Message-ID: <487791.c3891624653@nixpkgs.nixlore.dev>
In-Reply-To: <487791@nixpkgs.nixlore.dev>
References: <487791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487791#issuecomment-3891624653
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for your information this package currently already inherits its `version` from `treefmt` due to using `treefmt.withConfig`, so its currently set to `2.4.0`.
