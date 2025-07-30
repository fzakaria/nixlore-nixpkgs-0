From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asterisk: version updates
Date: Wed, 30 Jul 2025 16:39:23 +0000
Message-ID: <429640.c3137090390@nixpkgs.nixlore.dev>
In-Reply-To: <429640@nixpkgs.nixlore.dev>
References: <429640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429640#issuecomment-3137090390
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more pondering, I removed the bump of the `asterisk-stable` attribute to the 22 version. This PR can now be automatically backported and users of our stable and the default `asterisk` attribute won't have any suprises. However with this PR, we can at least test version 22 since its attribute is exposed at top-level.
