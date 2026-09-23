From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apps2samsung: init at 2.8.2
Date: Wed, 23 Sep 2026 09:54:09 +0000
Message-ID: <520288.c5792717485@nixpkgs.nixlore.dev>
In-Reply-To: <520288@nixpkgs.nixlore.dev>
References: <520288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520288#issuecomment-5792717485
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking at creating a package of this as well and I had finished it but then I found this PR. You can just use `buildDotnetModule` and actually build it from source rather than using the .tar.gz files
