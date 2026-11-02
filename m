From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvematrix: init at 1.4.0
Date: Mon, 02 Nov 2026 18:17:52 +0000
Message-ID: <579474.c6584785490@nixpkgs.nixlore.dev>
In-Reply-To: <579474@nixpkgs.nixlore.dev>
References: <579474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579474#issuecomment-6584785490
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend adding pkg-config and the native libraries this package uses. At minimum it need aws-lc. Otherwise it will just immediately break when the current staging-next is merged.
