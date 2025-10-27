From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGitHub: take `passthru` and avoid arbitrary arguments overwriting
Date: Mon, 27 Oct 2025 16:18:59 +0000
Message-ID: <456219.c3452159405@nixpkgs.nixlore.dev>
In-Reply-To: <456219@nixpkgs.nixlore.dev>
References: <456219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456219#issuecomment-3452159405
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~The CI seems to count the rebuilds according to `<pkg>.drvPath`. Since they are FOD, the `<pkg>.outPath` won't get changed.~

Update: I checked out the wrong branch, and will look again.
