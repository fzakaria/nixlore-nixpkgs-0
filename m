From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Sun, 04 Oct 2026 02:34:23 +0000
Message-ID: <557438.r5403948281@nixpkgs.nixlore.dev>
In-Reply-To: <557438@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#pullrequestreview-5403948281
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've submitted a PR https://github.com/NixOS/nixpkgs/pull/570021 to add the required DVD functionality to `ffmpeg-headless`. Upbrr reports DVD menu functionality as available (in Settings->Application Details) after that patch is applied.

I've been using upbrr from this derivation for a few days now and it has been working fine. I've compared against the upstream docker images and this seems to follow what they do fairly closely.

So... I'll say it looks good to me! Thanks @pta2002 for keeping working on this, and @connor-grady for the thorough review.

Reviewed-by: av-gal <av-gal@users.noreply.github.com>
