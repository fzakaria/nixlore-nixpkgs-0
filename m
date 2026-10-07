From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 9.14.0 -> 9.15.0
Date: Wed, 07 Oct 2026 05:01:05 +0000
Message-ID: <566874.c6031276520@nixpkgs.nixlore.dev>
In-Reply-To: <566874@nixpkgs.nixlore.dev>
References: <566874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566874#issuecomment-6031276520
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport fails because of missing podofo changes, and manually backporting it causes a memory leak in the tests on aarch64-linux. Don't have the time to debug this right now. Maybe I'm just missing some small thing.
