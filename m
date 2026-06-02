From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: faugus-launcher: Steam shortcuts use the .wrapped binary path
Date: Tue, 02 Jun 2026 00:53:04 +0000
Message-ID: <526939.c4597723702@nixpkgs.nixlore.dev>
In-Reply-To: <526939@nixpkgs.nixlore.dev>
References: <526939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526939#issuecomment-4597723702
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest PR #508497 doesn't have this issue and doesn't require any patches like this. It still uses absolute paths for either the steam or desktop shortcuts, but it doesn't point to the wrapped version.
