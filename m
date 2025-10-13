From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Mon, 13 Oct 2025 18:51:48 +0000
Message-ID: <442910.c3398682916@nixpkgs.nixlore.dev>
In-Reply-To: <442910@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#issuecomment-3398682916
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to rebase for 32, but unfortunately there are new apps which have somewhat broken package-lock.json files. I'll try to fix those, but probably not for 32.0.1 due to having too little time right now. I'll also try to fix the root cause of these issues, as otherwise we will probably have the issue over and over with each new patch release (and thus being unable to build without modified package-lock.json files).
