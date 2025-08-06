From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: caddy.withPlugins + protomaps/go-pmtiles/caddy
Date: Wed, 06 Aug 2025 10:25:33 +0000
Message-ID: <430090.c3159264638@nixpkgs.nixlore.dev>
In-Reply-To: <430090@nixpkgs.nixlore.dev>
References: <430090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430090#issuecomment-3159264638
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, what they are doing is totally alright. Caddy module's dependencies can be managed in the root go.mod or Caddy module's directory. Having mod/sum files inside the module directory will just be more convenient for our use case.
