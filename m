From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: Enable simde when avaliable, simplify option handling
Date: Wed, 25 Nov 2026 00:44:04 +0000
Message-ID: <589746.c7148819538@nixpkgs.nixlore.dev>
In-Reply-To: <589746@nixpkgs.nixlore.dev>
References: <589746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589746#issuecomment-7148819538
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be fine on x86, since vectorscan always enabled the x86 backend. For others it's a bit harder to tell what's going on in the vs repo, but for some it should be better, and some I'm not sure.
