From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Tue, 19 May 2026 21:38:15 +0000
Message-ID: <521761.r4323412863@nixpkgs.nixlore.dev>
In-Reply-To: <521761@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#pullrequestreview-4323412863
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove `hicolor-icon-theme` (it doesn't do anything here) and revert `b_lto` back to false.

Also, `libogg` have to be moved to `buildInputs` since we need the header on the linux side too.
