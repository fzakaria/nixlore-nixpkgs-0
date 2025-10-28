From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: remove broken run-program test
Date: Tue, 28 Oct 2025 19:35:42 +0000
Message-ID: <455569.c3458176564@nixpkgs.nixlore.dev>
In-Reply-To: <455569@nixpkgs.nixlore.dev>
References: <455569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455569#issuecomment-3458176564
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I opened https://github.com/NixOS/nixpkgs/pull/456541 as an alternative version of this that avoids disabling the test entirely (however my PR targets master since, at least for the initial pass, it has fewer rebuilds than this PR for whatever reason).

I also elaborate on the root cause in the commit msgs.
