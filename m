From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages: add license information
Date: Mon, 19 Oct 2026 07:48:35 +0000
Message-ID: <540767.c6262337046@nixpkgs.nixlore.dev>
In-Reply-To: <540767@nixpkgs.nixlore.dev>
References: <540767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540767#issuecomment-6262337046
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All looks good to me.

I also thought about the relicensing problem, but that's not specific to the rPackages tree, is it? All packages that add meta.licenses field manually have this problem. If anything, we're a bit better off because for most packages we rely on the upstream annotation.
