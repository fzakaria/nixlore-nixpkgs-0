From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] auto-patchelf: add --structured-logs feature, add test
Date: Mon, 26 Jan 2026 08:28:57 +0000
Message-ID: <483740.r3704989384@nixpkgs.nixlore.dev>
In-Reply-To: <483740@nixpkgs.nixlore.dev>
References: <483740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483740#pullrequestreview-3704989384
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi,

Thanks for the PR, it is clean, simple and tested.

I am not sure how picky I need to be around changes in this hapazard script, but I described two changes that make sense to me to keep code organized and all the features consistent together.

Please tell me if these make no sense at all, or if you do not have anytime to implement them.

Also, what is the purpose of that change ? Do you have a motivating example ? I assume the point is some kind of automated tool that would discover missing deps and add them on-demand ?
