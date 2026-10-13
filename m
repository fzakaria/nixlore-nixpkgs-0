From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chatgpt: repair incomplete bundled plugin caches
Date: Tue, 13 Oct 2026 17:21:24 +0000
Message-ID: <573417.c6151189173@nixpkgs.nixlore.dev>
In-Reply-To: <573417@nixpkgs.nixlore.dev>
References: <573417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573417#issuecomment-6151189173
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need this extra complexity in the launcher, though. We already discussed this in #551713 and decided to use `systemd-tmpfiles` for cache cleanup specifically.

I'd prefer to keep the current implementation simple, so I'm going to close this.
