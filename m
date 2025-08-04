From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows.mingw_w64: 12.0.0 -> 13.0.0
Date: Mon, 04 Aug 2025 03:38:47 +0000
Message-ID: <430515.c3149028078@nixpkgs.nixlore.dev>
In-Reply-To: <430515@nixpkgs.nixlore.dev>
References: <430515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430515#issuecomment-3149028078
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like you changed the test now, but I was thinking that you could simply have the test use the current package set, and if you didn't pull tests from this package in a host=mingw package set they would fail to eval because unsupported system.
