From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.customisation: small performance improvements for `extendDerivation`
Date: Mon, 18 May 2026 12:44:50 +0000
Message-ID: <520652.c4477799122@nixpkgs.nixlore.dev>
In-Reply-To: <520652@nixpkgs.nixlore.dev>
References: <520652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520652#issuecomment-4477799122
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to avoid duplication as much as I could, but I don't think there's really a good way to get around it. The whole point is to avoid primops in the happy case.
