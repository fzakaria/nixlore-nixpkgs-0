From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 363.1 -> 364
Date: Wed, 01 Jul 2026 18:27:34 +0000
Message-ID: <532225.c4858914172@nixpkgs.nixlore.dev>
In-Reply-To: <532225@nixpkgs.nixlore.dev>
References: <532225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532225#issuecomment-4858914172
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with it is a data race on a test. It is behaving properly but the test isn't dealing well with data races. I fixed it and I am going to send in a follow up.
