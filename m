From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glib: fix MinGW build
Date: Tue, 18 Aug 2026 03:08:07 +0000
Message-ID: <514333.c5323035207@nixpkgs.nixlore.dev>
In-Reply-To: <514333@nixpkgs.nixlore.dev>
References: <514333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514333#issuecomment-5323035207
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we're going to staging, can you replace all the optional `-D....` with a proper `lib.mesonEnable`? This is much more maintainable.
