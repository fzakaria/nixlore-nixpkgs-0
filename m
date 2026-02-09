From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.mdx: bad interaction with logs.lwt
Date: Mon, 09 Feb 2026 15:20:51 +0000
Message-ID: <488715.c3872370489@nixpkgs.nixlore.dev>
In-Reply-To: <488715@nixpkgs.nixlore.dev>
References: <488715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488715#issuecomment-3872370489
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then you can override `mdx` and call it with the version of `logs` that fits your needs.

~~~
(mdx.override { inherit logs; })
~~~
