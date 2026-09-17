From: "nyakase" <nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.21 -> 1.2.31
Date: Thu, 17 Sep 2026 20:12:45 +0000
Message-ID: <560021.c5720604065@nixpkgs.nixlore.dev>
In-Reply-To: <560021@nixpkgs.nixlore.dev>
References: <560021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560021#issuecomment-5720604065
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for custom credentials was added in 1.2.29 so no fiddling should be necessary:

https://github.com/user-attachments/assets/b8954d34-8329-4b4e-a427-0e3cf4786a97

In this picture I am using upstream's binary, when you build without credentials the toggle is forced on and hidden.
 They did this for every service whose credentials were removed (https://github.com/strawberrymusicplayer/strawberry/commit/45423789613c53b861093c536606ff53ebde15d1).
