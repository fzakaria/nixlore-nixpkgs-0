From: "sachin-sankar" <sachin-sankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pineconemc: init at 11.1.1
Date: Wed, 07 Oct 2026 13:17:44 +0000
Message-ID: <571215.c6038777542@nixpkgs.nixlore.dev>
In-Reply-To: <571215@nixpkgs.nixlore.dev>
References: <571215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571215#issuecomment-6038777542
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sheeeng The `ResourceFolderModel` test fails in the aarch64-darwin sandbox (the file watcher can't start, so `test_removeResource` times out), so I disabled checks on Darwin only. Linux still runs all 21 tests, and they pass. Darwin run all other tests successfully.
