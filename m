From: "iv-nn" <iv-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookorbit: 2.8.1 -> 2.9.0
Date: Mon, 07 Sep 2026 19:34:13 +0000
Message-ID: <560883.c5574938154@nixpkgs.nixlore.dev>
In-Reply-To: <560883@nixpkgs.nixlore.dev>
References: <560883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560883#issuecomment-5574938154
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, plugins works. The indexers need a new env var `BOOK_REQUEST_ENCRYPTION_KEY` to be added but I don't think it should be added to the module. If someone manage to test the download client integration feel free to comment here.
