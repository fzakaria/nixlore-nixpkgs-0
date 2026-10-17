From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubridge: mark as Linux-only
Date: Sat, 17 Oct 2026 10:54:54 +0000
Message-ID: <573346.c6233060693@nixpkgs.nixlore.dev>
In-Reply-To: <573346@nixpkgs.nixlore.dev>
References: <573346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573346#issuecomment-6233060693
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, we don't usually add an outdated version just to support a platform that upstream no longer supports. Is it easy to restore support for Darwin by introducing a simple, upstreamable patch? If not, it would be better to limit the platforms to Linux.
