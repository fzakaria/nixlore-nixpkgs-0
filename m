From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: disable more tests
Date: Tue, 27 Oct 2026 06:13:39 +0000
Message-ID: <578792.c6435153253@nixpkgs.nixlore.dev>
In-Reply-To: <578792@nixpkgs.nixlore.dev>
References: <578792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578792#issuecomment-6435153253
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to rebuild on master stalls on this test
`atuin> test db::sqlite::observe::driver::tests::concurrent_writers_no_loss has been running for over 60 seconds`
