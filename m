From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-qbittorrent-exporter: 1.13.0 -> 2.0.1
Date: Sun, 31 May 2026 15:57:50 +0000
Message-ID: <526016.c4587225148@nixpkgs.nixlore.dev>
In-Reply-To: <526016@nixpkgs.nixlore.dev>
References: <526016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526016#issuecomment-4587225148
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I was wondering why there was no automated update, but apparently the `/src` directory disappeared. I agree, this change update is necessary for everyone on 5.2.0 or above. As 26.05 is on 5.2.1 the old version wouldn't work, so backporting this breaking change is necessary.
