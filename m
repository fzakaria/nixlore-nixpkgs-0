From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.42-47 -> 2.42-50, fixes CVE-2026-0915, CVE-2026-0861
Date: Sat, 17 Jan 2026 07:02:20 +0000
Message-ID: <480822.c3762820068@nixpkgs.nixlore.dev>
In-Reply-To: <480822@nixpkgs.nixlore.dev>
References: <480822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480822#issuecomment-3762820068
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: Would this close #480802 entirely?

Yes it would. Updated the commit message to reflect that.

As discussed last evening in Matrix, this isn't severe enough to restart the ongoing staging-next. Retargeted to staging.

> Seems good -- is there any particular way you test changes to fundamental packages like this, or just let it rip on Hydra?

I usually do
* go through the diff we're pulling in
* make sure basic packages build (at the very least `hello`)

on small updates like this.
