From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jsoncons: 1.8.1 -> 1.9.0
Date: Sun, 09 Aug 2026 05:45:31 +0000
Message-ID: <550324.c5230009458@nixpkgs.nixlore.dev>
In-Reply-To: <550324@nixpkgs.nixlore.dev>
References: <550324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550324#issuecomment-5230009458
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir Thanks for the fix. The incompatibility with jsoncons 1.9.0 has now been fixed upstream: https://github.com/apache/kvrocks/pull/3580. Would you mind backporting that upstream fix as a patch instead of using -fpermissive?
