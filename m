From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb-7.0.22
Date: Thu, 09 Oct 2025 03:16:17 +0000
Message-ID: <450088.c3383899477@nixpkgs.nixlore.dev>
In-Reply-To: <450088@nixpkgs.nixlore.dev>
References: <450088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450088#issuecomment-3383899477
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke after updating pcre2 to 10.46. Using the vendored pcre2 works for now. See https://github.com/NixOS/nixpkgs/pull/443586
