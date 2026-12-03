From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/continuwuity: remove user & group options
Date: Thu, 03 Dec 2026 13:03:37 +0000
Message-ID: <591420.r6170339013@nixpkgs.nixlore.dev>
In-Reply-To: <591420@nixpkgs.nixlore.dev>
References: <591420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591420#pullrequestreview-6170339013
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I'd be fine with removing the group option when systemd socket activation (https://forgejo.ellis.link/continuwuation/continuwuity/issues/2087) is implemented

Agreed. As long as the id-mapped mounts work as expected and we can prove it doesn't break external setups, I am fine with getting this merged. So I propose we wait until https://forgejo.ellis.link/continuwuation/continuwuity/pulls/2095 lands in a stable release of continuwuity, then only make this breaking change on unstable. Please add release notes for 27.05 as well (requesting changes because of this).
