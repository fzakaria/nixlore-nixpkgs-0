From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: avoid duplicate X-Robots-Tag header, remove option nginx.recommendedHttpHeaders
Date: Tue, 07 Oct 2025 11:02:36 +0000
Message-ID: <449186.c3376387976@nixpkgs.nixlore.dev>
In-Reply-To: <449186@nixpkgs.nixlore.dev>
References: <449186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449186#issuecomment-3376387976
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would do it the other way around and not set the header in nginx, if it  is already set by Nextcloud itself.
In any case, multiple X-Robots-Tag are fine and should not cause any issues (see https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/X-Robots-Tag for some examples). I feel like this is up to the app to handle correctly and not the server deployment.
