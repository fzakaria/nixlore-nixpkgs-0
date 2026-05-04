From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: don't leak occ commands to journal
Date: Mon, 04 May 2026 12:04:19 +0000
Message-ID: <515392.c4370863845@nixpkgs.nixlore.dev>
In-Reply-To: <515392@nixpkgs.nixlore.dev>
References: <515392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515392#issuecomment-4370863845
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm beginning to wonder if there's much left we can do except for adding this to the manual. wdyt?

Sounds good, but I still wonder what I should do then. I have some occ invocations to set a few app configs and I don't see how I should do it in a different way that would prevent this leak.
