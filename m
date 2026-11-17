From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpstan: enable turbo extension
Date: Tue, 17 Nov 2026 12:48:32 +0000
Message-ID: <588782.c6948485379@nixpkgs.nixlore.dev>
In-Reply-To: <588782@nixpkgs.nixlore.dev>
References: <588782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588782#issuecomment-6948485379
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This extension only used by phpstan and we only build it for 1 php version. If phpstan was in phpPackages then I would consider it. Otherwise we would build the extension 4 times when only 1 is ever used.
