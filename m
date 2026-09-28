From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: run the pytest suite as a NixOS VM test
Date: Mon, 28 Sep 2026 20:54:55 +0000
Message-ID: <567691.c5878357652@nixpkgs.nixlore.dev>
In-Reply-To: <567691@nixpkgs.nixlore.dev>
References: <567691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567691#issuecomment-5878357652
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From looking into this, I don't think containers are a option. BuildStream, official plugins, and the community plugins will need certain capabilities, and at least `/dev/fuse` for the bubblewrap sandbox that BuildStream runs the test suite inside of.

If there's a way around the lack of `/dev/fuse`, I'd be open to refactoring, but I feel that using a VM is a good way around this AIUI.
