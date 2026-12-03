From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.gql: skip broken tests
Date: Thu, 03 Dec 2026 12:52:09 +0000
Message-ID: <596981.c7378961630@nixpkgs.nixlore.dev>
In-Reply-To: <596981@nixpkgs.nixlore.dev>
References: <596981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596981#issuecomment-7378961630
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

skytemple-files couldn't build before because of the errors building gql, so this is an improvement for it, I'll skip that test in a separate PR to master and then backport it.
