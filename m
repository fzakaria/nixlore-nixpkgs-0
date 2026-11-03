From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] rustc_1_97: use llvmPackages_22
Date: Tue, 03 Nov 2026 00:51:53 +0000
Message-ID: <582231.c6592433443@nixpkgs.nixlore.dev>
In-Reply-To: <582231@nixpkgs.nixlore.dev>
References: <582231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582231#issuecomment-6592433443
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm bisecting when the pnpm tests broke: sometime between 718f670e845328e9c2cecdd832835712b2cbd065 and 08d3a97586f6b6343b3b5e799980773629432610. I will fix seperately. 

(Edit: it was 34ce8802f0c416f14ecaffd5e6ec5b9245af7563)
