From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: anytype-heart
Date: Fri, 11 Dec 2026 10:45:03 +0000
Message-ID: <600159.c7617902316@nixpkgs.nixlore.dev>
In-Reply-To: <600159@nixpkgs.nixlore.dev>
References: <600159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600159#issuecomment-7617902316
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause is tantivy-go, and used zstd crates have newer releases which add compatibility.
