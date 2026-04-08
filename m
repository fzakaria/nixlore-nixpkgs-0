From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.util-linuxMinimal: fix build
Date: Wed, 08 Apr 2026 07:41:48 +0000
Message-ID: <507581.c4204615332@nixpkgs.nixlore.dev>
In-Reply-To: <507581@nixpkgs.nixlore.dev>
References: <507581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507581#issuecomment-4204615332
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's fixing a problem introduced in master..staging-next, I think.

That's correct. Sorry about the rebuilds, I didn't think to guard the patch with `lib.optionals`.
