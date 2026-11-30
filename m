From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildDotnetModule: disable IPv6 for darwin tests with local networking
Date: Mon, 30 Nov 2026 13:27:45 +0000
Message-ID: <592026.c7279879590@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026#issuecomment-7279879590
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If preventing errors like that is important, I could introduce a derivation attribute like

This wouldn't change any derivations, so we can easily add that in the unlikely event that it's needed.
