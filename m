From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Wed, 21 Oct 2026 22:37:20 +0000
Message-ID: <472287.c6328094084@nixpkgs.nixlore.dev>
In-Reply-To: <472287@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#issuecomment-6328094084
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee i know the tests you asked for aren't here yet, but i think this is still an improvement even without those. the issue this PR fixes (https://github.com/NixOS/nixpkgs/issues/415397) is still open, and i still occasionally get pinged around it: this PR seems to be the most technically correct fix among what i've seen proposed so i'd like to [do a bit of manual validation and then] merge this as-is, assuming there are no objections.
