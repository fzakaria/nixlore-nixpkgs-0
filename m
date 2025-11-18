From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro: 0.5.9 -> 0.6.0
Date: Tue, 18 Nov 2025 20:12:24 +0000
Message-ID: <462441.r3479623363@nixpkgs.nixlore.dev>
In-Reply-To: <462441@nixpkgs.nixlore.dev>
References: <462441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462441#pullrequestreview-3479623363
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks great, thanks for catching that. I didn't realize they changed the way the API works _(and that I was one zero away from not having to worry about it at all...)_.

All that's needed now is to run the update script again, to get kiro 0.6.0 that released yesterday (and update the PR title). I've done that locally and can confirm that 0.6.0 works on x86_64-linux.
