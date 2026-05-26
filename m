From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weaviate-client: 4.20.5 -> 4.21.0; fix darwin build
Date: Tue, 26 May 2026 11:36:45 +0000
Message-ID: <524101.c4543845504@nixpkgs.nixlore.dev>
In-Reply-To: <524101@nixpkgs.nixlore.dev>
References: <524101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524101#issuecomment-4543845504
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linux errors also look linked to mock tests, would you mind disabling it for everything for now.
Maybe commenting it out and saying it just fails on every platform. Just to fix Linux at the same time.
