From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caldav: fix building on darwin
Date: Wed, 12 Aug 2026 18:04:24 +0000
Message-ID: <538501.c5270689201@nixpkgs.nixlore.dev>
In-Reply-To: <538501@nixpkgs.nixlore.dev>
References: <538501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538501#issuecomment-5270689201
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, why is this necessary when we have `writableTmpDirAsHomeHook` in `nativeCheckInputs`?
