From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel-language-server: init at 0-unstable-2026-01-15
Date: Thu, 08 Jan 2026 22:02:34 +0000
Message-ID: <452978.c3726019552@nixpkgs.nixlore.dev>
In-Reply-To: <452978@nixpkgs.nixlore.dev>
References: <452978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452978#issuecomment-3726019552
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it seems to work fine, but I think I found a better approach for handling it: https://github.com/mattwparas/steel/pull/592. Besides steel-language-server, we could also have separate packages for forge and only the interpreter, you can include all of them in this PR in separate commits, or only steel-language-server, and I init the rest of the packages
