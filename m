From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud32: init at 32.0.0
Date: Mon, 06 Oct 2025 20:45:17 +0000
Message-ID: <446632.r3307246201@nixpkgs.nixlore.dev>
In-Reply-To: <446632@nixpkgs.nixlore.dev>
References: <446632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446632#pullrequestreview-3307246201
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, mostly. A few notes:

* we need release notes
* in `nextcloud.md` there's the latest version mentioned, this needs an update
* any opinions on what to do abotu this  AppAPI deploy daemon  thing? Personally, I'm not too interested in it given it's mostly for slop applications, but if there's a trivial knob to expose, we may wanna do it anyways.

Speaking of which...

> It would be nice if we could somehow reduce the amount of changes needed to add/remove a major version, because I have to look at the git history every time to check what I need to do 😅

The version handling logic hasn't changed in 5 years notably, so I'm open to suggestions.
Personally, I don't have a really good idea given the information is so cluttered across multiple places (tests, module, docs) and there's no non-ad-hoc way to transfer informatnion between those, so I'm afraid I don't have a good answer.
