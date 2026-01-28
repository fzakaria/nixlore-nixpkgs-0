From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.xmlm: set pname instead of name
Date: Wed, 28 Jan 2026 04:49:01 +0000
Message-ID: <484539.r3714567142@nixpkgs.nixlore.dev>
In-Reply-To: <484539@nixpkgs.nixlore.dev>
References: <484539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484539#pullrequestreview-3714567142
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please keep the correct pname: `ocaml${ocaml.version}-${pname}`.
