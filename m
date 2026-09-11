From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 11 Sep 2026 13:14:28 +0000
Message-ID: <560431.c5634959175@nixpkgs.nixlore.dev>
In-Reply-To: <560431@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#issuecomment-5634959175
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite the commit message suggesting modernization only, this seems to make changes all over the place. I don't want to go through every line and ask "why", and there's a few things here that seem dubious (Sandro already pointed out a few).

Could you instead either drop changes unrelated to modernization, or put them into their own commits with documented rationale?
