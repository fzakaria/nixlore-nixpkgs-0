From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvazaar: disable tests on darwin
Date: Sun, 16 Nov 2025 07:56:49 +0000
Message-ID: <461877.c3538311832@nixpkgs.nixlore.dev>
In-Reply-To: <461877@nixpkgs.nixlore.dev>
References: <461877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461877#issuecomment-3538311832
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like one specific test is failing, so we can disable only that. I also noticed that we're still locally patching something that was upstreamed, so we can drop that. I had the changes done locally so I've pushed them as a separate PR but I have no strong attachment either way.
