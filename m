From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libdjinterop: 0.26.1 -> 0.27.1
Date: Tue, 30 Jun 2026 12:49:44 +0000
Message-ID: <536693.c4843641498@nixpkgs.nixlore.dev>
In-Reply-To: <536693@nixpkgs.nixlore.dev>
References: <536693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536693#issuecomment-4843641498
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I first added package sqlite_modern_cpp to replace vendored headers in libdjinterop. I then broke that out into https://github.com/NixOS/nixpkgs/pull/537032 to make review easier.

The build failed on osx (see https://github.com/xsco/libdjinterop/issues/185) which was fixed upstream by updating vendored howard-hinnant-date. I thought it best to use the version provided in nixpkgs.
