From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud31: 31.0.12 -> 31.0.13, nextcloud32: 32.0.3 -> 32.0.5, nextcloudPackages: update
Date: Thu, 15 Jan 2026 21:12:05 +0000
Message-ID: <480359.c3756882828@nixpkgs.nixlore.dev>
In-Reply-To: <480359@nixpkgs.nixlore.dev>
References: <480359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480359#issuecomment-3756882828
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is extremely likely that 32.0.5 will be released tomorrow, because 32.0.4 has a pretty serious bug (for which I'm unfortunately responsible for :grimacing:): https://github.com/nextcloud/server/issues/57572

So let's avoid rolling out the faulty release and jump to 32.0.5 straight away once released.
