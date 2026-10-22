From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cronet-go,sing-box: remove distrust certs
Date: Thu, 22 Oct 2026 12:47:28 +0000
Message-ID: <576980.r5614363732@nixpkgs.nixlore.dev>
In-Reply-To: <576980@nixpkgs.nixlore.dev>
References: <576980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576980#pullrequestreview-5614363732
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly looks good.  Can we add some way to fail the build when upstream no longer has these certs, so that we can remove the fixes?
