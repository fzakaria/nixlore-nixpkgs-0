From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drupal: 11.2.5 -> 11.3.0-alpha1
Date: Mon, 10 Nov 2025 14:15:19 +0000
Message-ID: <460253.c3511930635@nixpkgs.nixlore.dev>
In-Reply-To: <460253@nixpkgs.nixlore.dev>
References: <460253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460253#issuecomment-3511930635
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per Drupal's release notes for [11.3.0alpha1](https://www.drupal.org/project/drupal/releases/11.3.0-alpha1), this is an alpha release, and it is not a good candidate for use in production websites. For that reason, I think we should skip this (and other) alpha updates and instead target the main 11.2.x series. It looks like there are some updates for 11.2.6 and 11.2.7 that would be a better candidate for merging into nixpkgs. I'll prepare a branch and update this manually.

My guess is that the update script needs to be updated to ignore "alpha", "beta", and "rc*" tags.
