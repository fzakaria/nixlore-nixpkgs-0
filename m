From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercat: 1.6.10 -> 1.6.13
Date: Fri, 28 Aug 2026 11:27:30 +0000
Message-ID: <556492.c5451960212@nixpkgs.nixlore.dev>
In-Reply-To: <556492@nixpkgs.nixlore.dev>
References: <556492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556492#issuecomment-5451960212
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure is due to `strncpy()` removal in Linux 7.2.

@stv0g Im in favor of ignoring and merging anyway pending upstream fix if you dont have any objections.
