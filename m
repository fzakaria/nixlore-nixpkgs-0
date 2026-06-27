From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/outline: allow DATABASE_URL override from environment
Date: Sat, 27 Jun 2026 10:25:35 +0000
Message-ID: <532600.c4816734683@nixpkgs.nixlore.dev>
In-Reply-To: <532600@nixpkgs.nixlore.dev>
References: <532600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532600#issuecomment-4816734683
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today my Outline installation is complaining about its database URL, and I think the complaint is that the string contains an embedded single quote: `"error":"Failed to parse: \"'postgres://localhost/outline?host=/run/postgresql'\". Ensure special characters in database URL are encoded"`.

I bet this PR is related. Later today I'll try to write a test that catches this and fix it, if no-one beats me to it.
