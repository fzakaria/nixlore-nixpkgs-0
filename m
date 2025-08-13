From: "ldare373" <ldare373@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: immich
Date: Wed, 13 Aug 2025 18:56:43 +0000
Message-ID: <433024.c3185113498@nixpkgs.nixlore.dev>
In-Reply-To: <433024@nixpkgs.nixlore.dev>
References: <433024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433024#issuecomment-3185113498
X-GitHub-Login: ldare373
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would work. I was also thinking we could add a timestamp per-url to `sources.json`.
Fetching at startup could fail at runtime, but would also make maintaining the package easier and wouldn't need to use archive.org.
