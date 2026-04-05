From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Sun, 05 Apr 2026 00:04:48 +0000
Message-ID: <506793.c4187957868@nixpkgs.nixlore.dev>
In-Reply-To: <506793@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#issuecomment-4187957868
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some commits may hurt readability more than increase performance, i am fine with removing them. Also +7.5% list_bytes regression, investigating.  ~~Oh yeah also unexpected rebuilds~~
