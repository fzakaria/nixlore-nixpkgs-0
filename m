From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensoldat: unstable-2022-07-02 -> unstable-2024-04-21
Date: Wed, 22 Oct 2025 20:25:35 +0000
Message-ID: <452334.c3434096778@nixpkgs.nixlore.dev>
In-Reply-To: <452334@nixpkgs.nixlore.dev>
References: <452334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452334#issuecomment-3434096778
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>If we bump to opensoldat @ 220468f558f6932ba1dc180a9ef84913d07ab324, we can drop all patches, right?

There [were "breaking" changes in more recent commits](https://github.com/opensoldat/opensoldat/commit/8ff363de49d348bb574073461de12ff742b06058), but I guess since this is an alpha anyway, we should target latest commit when updating indeed.

I've tried building and running with the latest changes.
