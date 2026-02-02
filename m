From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kwallet: add gpgmepp for GPG wallet support
Date: Mon, 02 Feb 2026 07:48:11 +0000
Message-ID: <486171.c3833498417@nixpkgs.nixlore.dev>
In-Reply-To: <486171@nixpkgs.nixlore.dev>
References: <486171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486171#issuecomment-3833498417
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gpgme` normal can be removed now, I've actually done that in https://github.com/NixOS/nixpkgs/pull/479797/changes/ad009797c223affa050921ee5922aa5f7273a549 but didn't realize that it also affected older versions until now.
