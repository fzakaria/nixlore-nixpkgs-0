From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4: build web UI from source
Date: Thu, 26 Nov 2026 01:47:05 +0000
Message-ID: <593345.c7180126592@nixpkgs.nixlore.dev>
In-Reply-To: <593345@nixpkgs.nixlore.dev>
References: <593345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593345#issuecomment-7180126592
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS test failure is due to https://github.com/NixOS/nixpkgs/pull/566944
MacOS failures are due to sandbox enabled (the failed tests should be skipped on darwin).
