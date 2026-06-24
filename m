From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: fix missing build dependency (darwin)
Date: Wed, 24 Jun 2026 18:09:09 +0000
Message-ID: <534779.c4792292787@nixpkgs.nixlore.dev>
In-Reply-To: <534779@nixpkgs.nixlore.dev>
References: <534779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534779#issuecomment-4792292787
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and also it seems to be only needed on darwin

That's wrong, it seems just that qtwayland shadows the need on Linux (which has qtshadertools as a recursive dependency).
