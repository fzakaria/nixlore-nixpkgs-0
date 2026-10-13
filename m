From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Tue, 13 Oct 2026 21:23:48 +0000
Message-ID: <573155.c6155496901@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-6155496901
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed another commit to include the CHICKEN major version in an egg's package name so that it shows up in the store path. This isn't really germane to the overall change but I think it's quite useful to have for debugging. Since it's such a simple change, I hope it's alright to include here.

@nagy Cool, at first glance, I like your refinement idea! Will look deeper into it with a fresh mind tomorrow!
