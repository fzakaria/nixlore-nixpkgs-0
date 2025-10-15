From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby3.3-mathematical
Date: Wed, 15 Oct 2025 09:44:13 +0000
Message-ID: <451485.c3405520804@nixpkgs.nixlore.dev>
In-Reply-To: <451485@nixpkgs.nixlore.dev>
References: <451485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451485#issuecomment-3405520804
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`asciidoctor` does not seem to depend on `ruby3.3-mathematical`. `asciidoctor-with-extensions` does, though.

And `ruby3.3-mathematical` is broken on `master` (currently at cb8304cbc351fff5294f0eb5e9874db894948340), too.
