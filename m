From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetch{url,zip}: use basename of URL without the query string as the default derivation name
Date: Fri, 20 Mar 2026 06:45:14 +0000
Message-ID: <500862.c4095999290@nixpkgs.nixlore.dev>
In-Reply-To: <500862@nixpkgs.nixlore.dev>
References: <500862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500862#issuecomment-4095999290
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Theoretically this reduces rebuilds if the source url were to change,

And this happens for the case where there are mirrors. It is easy to solve: if we don't want the derivation name to change, just specify the name in the fetcher arguments.
