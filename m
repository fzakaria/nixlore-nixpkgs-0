From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Thu, 08 Jan 2026 21:37:28 +0000
Message-ID: <435964.c3725946541@nixpkgs.nixlore.dev>
In-Reply-To: <435964@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#issuecomment-3725946541
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I [said][1], I agree with the deprecation or removal now since the situation has changed.

---

> this deprecation will have to be backported to 25.11

I do not think it is a "have to".  Quite the opposite, the deprecation does not seem to be a qualified backport according to https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases.

> in the off-chance that the Savannah administrators decide to re-enable the feature or that there exists a savannah package that still has snapshots or snapshots are re-enabled for some packages but not all

It would be good to ask Savannah admins about the current state and future plan of cgit snapshot.  Would you like to do it?

[1]: https://github.com/NixOS/nixpkgs/pull/477666#issuecomment-3720861385
