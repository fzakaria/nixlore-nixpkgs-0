From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abook: fix Darwin build by setting `CFLAGS=-std=gnu17`
Date: Sun, 26 Apr 2026 16:26:39 +0000
Message-ID: <512942.c4322475076@nixpkgs.nixlore.dev>
In-Reply-To: <512942@nixpkgs.nixlore.dev>
References: <512942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512942#issuecomment-4322475076
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the go-to method for confirming the number of rebuilds?

Look at the "Labels" section in the sidebar of this PR. In this case, it says the change rebuilds between 1 and 10 packages on Darwin, and the same on Linux.
