From: "ginkogruen" <ginkogruen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: re-add server
Date: Thu, 13 Aug 2026 17:43:55 +0000
Message-ID: <552347.c5284298005@nixpkgs.nixlore.dev>
In-Reply-To: <552347@nixpkgs.nixlore.dev>
References: <552347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347#issuecomment-5284298005
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally am not sure the `cook-cli-minimal` package is needed as I imagine the target audience is very tiny. I'd rather leave it up to people to override the package than offering an additional version as I feel like disabling core features is a niche use case.

In any case I'd prefer for `cook-cli` to stay the fully featured default mirroring the official released binary except for, of course, the update feature.
