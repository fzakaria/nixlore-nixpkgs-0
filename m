From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.commasemi-nvim: init at 2025-03-06
Date: Thu, 21 Aug 2025 18:32:49 +0000
Message-ID: <435518.c3211675860@nixpkgs.nixlore.dev>
In-Reply-To: <435518@nixpkgs.nixlore.dev>
References: <435518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435518#issuecomment-3211675860
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess I'm just tired of the nixpkgs-ci bot adding the `12. first-time contribution` label to all my repos because I'm not officially on the maintainers list. It would also be nice to be able to add the backport label

Hm. That's interesting to hear. That's not the intended behaviour of that label. (cc @NixOS/nixpkgs-ci)

We're using _GitHub's_ API which specifies the author's relationship to the repo: https://github.com/NixOS/nixpkgs/blob/1a08a8b3d3f727de1ebb1fd667be254e44a6331b/ci/github-script/labels.js#L59-L63

The same one that defines this tag:

https://github.com/user-attachments/assets/4cd05086-b644-4002-a99e-8cc27188befb

My understanding is that once you've landed a commit on our default branch (`master`) GitHub should stop considering you a "first time" contributor.

I see you (so far) have one [PR merged into master](https://github.com/NixOS/nixpkgs/issues?q=sort%3Aupdated-desc%20is%3Apr%20state%3Aclosed%20is%3Amerged%20author%3Agignsky%20base%3Amaster) (https://github.com/NixOS/nixpkgs/pull/433412, which was merged 2025-08-13; congrats btw). _This_ PR was opened 2025-08-21 so I'd expect GitHub to know the other was merged...
