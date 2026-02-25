From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre-web-0.6.25
Date: Wed, 25 Feb 2026 20:15:35 +0000
Message-ID: <493387.c3961782601@nixpkgs.nixlore.dev>
In-Reply-To: <493387@nixpkgs.nixlore.dev>
References: <493387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493387#issuecomment-3961782601
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seem to be caused by flask_limiter bump, more info here: https://github.com/janeczku/calibre-web/issues/3579

should be resolved by bumping calibre-web to latest commit in #494140
