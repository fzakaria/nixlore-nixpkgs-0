From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split kate into kate & kwrite
Date: Thu, 28 May 2026 20:30:53 +0000
Message-ID: <524536.c4567949915@nixpkgs.nixlore.dev>
In-Reply-To: <524536@nixpkgs.nixlore.dev>
References: <524536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524536#issuecomment-4567949915
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the referenced issue, this is truly pointless. 

The problem with the *approach* is that you are editing generated files which will be overwritten next time kde gear is bumped.
