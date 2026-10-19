From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno-cli: remove canvas buildtime dependencies
Date: Mon, 19 Oct 2026 07:16:50 +0000
Message-ID: <572790.r5568128700@nixpkgs.nixlore.dev>
In-Reply-To: <572790@nixpkgs.nixlore.dev>
References: <572790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572790#pullrequestreview-5568128700
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, I see the closure size shrunk from 1.2G -> 486M, package test passes.

For now this is a good step forward for the package, but I believe in the future we should remove canvas as a runtime dependency which would probably allow dropping pango, pkg-config, node-gyp stuff  and the darwin clang override.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
