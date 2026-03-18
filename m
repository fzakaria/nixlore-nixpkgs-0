From: "j178" <j178@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prek: Declare runtime dependencies
Date: Wed, 18 Mar 2026 07:46:32 +0000
Message-ID: <500949.c4080405313@nixpkgs.nixlore.dev>
In-Reply-To: <500949@nixpkgs.nixlore.dev>
References: <500949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500949#issuecomment-4080405313
X-GitHub-Login: j178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> prek assumes that python are on the PATH

No, prek only needs Python and uv if you’re using Python hooks, so I don’t think they should be listed as runtime dependencies.
