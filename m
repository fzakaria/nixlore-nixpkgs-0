From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruno: fix build on Darwin
Date: Mon, 20 Oct 2025 11:10:21 +0000
Message-ID: <453796.c3421623662@nixpkgs.nixlore.dev>
In-Reply-To: <453796@nixpkgs.nixlore.dev>
References: <453796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453796#issuecomment-3421623662
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! It looks like this is a good fix. The code comment you borrowed from the other package isn't quite right since it isn't keytar that fails in Bruno's dependencies. If I'm reading the error right it's probably more broadly "clang21 breaks gyp builds" that would be an applicable code comment here or anywhere else this has started to happen.
