From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream-plugins: Use `finalAttrs` pattern, fix `meta.changelog`
Date: Thu, 17 Sep 2026 17:07:48 +0000
Message-ID: <510073.c5718313829@nixpkgs.nixlore.dev>
In-Reply-To: <510073@nixpkgs.nixlore.dev>
References: <510073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510073#issuecomment-5718313829
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using `buildstream.meta.platforms` here seems fragile, as now there is a dependency loop. `buildstream.meta.platforms` is also set to `lib.platforms.linux` so nothing is changing.

@Skyb0rg007 I think to unblock this MR, I'll revert the `meta.platforms` change. I think there's value in having `finalAttrs` though.
