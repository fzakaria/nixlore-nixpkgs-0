From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] qalculate-gtk: fix build by removing already applied patch
Date: Sat, 30 May 2026 18:19:12 +0000
Message-ID: <525822.c4583676734@nixpkgs.nixlore.dev>
In-Reply-To: <525822@nixpkgs.nixlore.dev>
References: <525822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525822#issuecomment-4583676734
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar This PR fixed an issue created in #524093, which itself wasn't backported, so the issue doesn't exist in 26.05 and the patch is still necessary.
