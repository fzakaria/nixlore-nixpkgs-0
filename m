From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Tue, 30 Jun 2026 13:16:35 +0000
Message-ID: <507531.c4843887633@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4843887633
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems resolved in 26.05?

The issue is data-dependent. I suspect it merely isn't being tripped on current hyrdra build: https://github.com/ak2k/nix-507531-scope/blob/main/REPORT.md#affected-packages
