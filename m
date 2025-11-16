From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add Ringboard pkg and service module
Date: Sun, 16 Nov 2025 07:21:46 +0000
Message-ID: <445583.c3538212339@nixpkgs.nixlore.dev>
In-Reply-To: <445583@nixpkgs.nixlore.dev>
References: <445583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445583#issuecomment-3538212339
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, this seems like a race condition. The Ctrl+A Ctrl+C likely did not actually copy the contents. Not sure what would be the best way to go about it, but we could possibly fail the search command instantly, and try re-doing the copy step over in a loop?
