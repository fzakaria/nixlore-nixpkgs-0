From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: 0.9.1 -> 0.9.9
Date: Thu, 08 Oct 2026 09:40:07 +0000
Message-ID: <563589.c6057070743@nixpkgs.nixlore.dev>
In-Reply-To: <563589@nixpkgs.nixlore.dev>
References: <563589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563589#issuecomment-6057070743
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the issue isn't between 0.9.6 and 0.9.7 its just a general issue because of the `libdex` update, the package just won't build since it requires a higher `libdex` version which is being updated in https://github.com/NixOS/nixpkgs/pull/559510

`libdex` seems to have been updated in 0.9.4
