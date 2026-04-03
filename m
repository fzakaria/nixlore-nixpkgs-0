From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] itgmania: add new package scope for themes, update to 1.2.1
Date: Fri, 03 Apr 2026 18:19:10 +0000
Message-ID: <501591.c4184626629@nixpkgs.nixlore.dev>
In-Reply-To: <501591@nixpkgs.nixlore.dev>
References: <501591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501591#issuecomment-4184626629
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only problems is that it still shows there is an update because apparently 1.2.1 is newer than what it sees as 1.2.1-beta-unknown.

Thanks for testing :)

I added two CMake flags (-DWITH_NIGHTLY_RELEASE=Off and -DWITH_FULL_RELEASE=On) from the ITGmania CI and it shows up as 1.2.1 now
