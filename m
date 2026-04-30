From: "avrahamappel-humi" <avrahamappel-humi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Thu, 30 Apr 2026 18:58:23 +0000
Message-ID: <507531.c4355385081@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4355385081
X-GitHub-Login: avrahamappel-humi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arpd The zsh failure is likely caused by https://github.com/NixOS/nixpkgs/issues/513543. I added the patch from https://github.com/NixOS/nixpkgs/pull/513971 and that fixed it for me
