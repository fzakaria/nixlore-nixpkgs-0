From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phpfpm: escape ini values
Date: Fri, 03 Jul 2026 16:37:52 +0000
Message-ID: <516530.r4627133071@nixpkgs.nixlore.dev>
In-Reply-To: <516530@nixpkgs.nixlore.dev>
References: <516530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516530#pullrequestreview-4627133071
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Have you checked whether escaping `$` actually works? See https://github.com/NixOS/nixpkgs/pull/310616#discussion_r3188369782 for a previous discussion.

EDIT: ah lol that was you :D 

I believe my question would be then why do we still escape $ if this doesn't help anyways?
