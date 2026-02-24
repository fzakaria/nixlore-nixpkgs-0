From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: guitarix
Date: Tue, 24 Feb 2026 19:45:49 +0000
Message-ID: <493717.c3954351805@nixpkgs.nixlore.dev>
In-Reply-To: <493717@nixpkgs.nixlore.dev>
References: <493717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493717#issuecomment-3954351805
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this was caused by the recent upgrade to boost 1.89. They removed the `system` stub - unused since boost 1.69 - which guitarix expects to be present.
