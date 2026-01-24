From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php85: init at 8.5.2
Date: Sat, 24 Jan 2026 11:09:57 +0000
Message-ID: <481104.r3701431866@nixpkgs.nixlore.dev>
In-Reply-To: <481104@nixpkgs.nixlore.dev>
References: <481104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481104#pullrequestreview-3701431866
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Even though I'm still not particularly happy about this de-facto vendoring of `lexbor`, just including the headers where necessary is IMHO the way better solution.

No final approval yet because CI is red.
@NixOS/nixpkgs-ci is there a way to reasonably add versioned attributes into `by-name` now given that this is what the CI wants from us?
