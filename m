From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.3.6 -> 1.4.4
Date: Mon, 01 Jun 2026 08:56:50 +0000
Message-ID: <526595.c4591042438@nixpkgs.nixlore.dev>
In-Reply-To: <526595@nixpkgs.nixlore.dev>
References: <526595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526595#issuecomment-4591042438
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.4 has breaking changes as per the release notes. So we can backport 1.3.7 (ideally split into a separate commit) to NixOS 26.05 but not the rest.
