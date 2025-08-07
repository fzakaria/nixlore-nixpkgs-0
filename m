From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: make withPlugins support replacements
Date: Thu, 07 Aug 2025 11:51:50 +0000
Message-ID: <430941.c3163837095@nixpkgs.nixlore.dev>
In-Reply-To: <430941@nixpkgs.nixlore.dev>
References: <430941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430941#issuecomment-3163837095
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!

There's already an effort on this in #417247, but I feel like that PR can be improved significantly. This looks way cleaner and I'll take a look in the coming days.

Btw, could you also lift `doInstallCheck` into `withPlugins` argument like [this](https://github.com/NixOS/nixpkgs/pull/417247/files#diff-475c7813feba104cf90455baba7b8350bad6edd2bc5a629f3fd6747d929afa02R32)? Good error message is always important.
