From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-berry-fetchers: Allow impure env vars
Date: Sun, 07 Jun 2026 16:20:41 +0000
Message-ID: <522626.c4643234758@nixpkgs.nixlore.dev>
In-Reply-To: <522626@nixpkgs.nixlore.dev>
References: <522626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522626#issuecomment-4643234758
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/529185 bumps yarn-berry-fetcher to 1.3.0, which uses `reqwest`, which properly supports using a custom CA and `HTTP_PROXY`.
