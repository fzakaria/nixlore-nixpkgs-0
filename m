From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Wed, 28 Oct 2026 21:53:28 +0000
Message-ID: <565635.c6481609073@nixpkgs.nixlore.dev>
In-Reply-To: <565635@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#issuecomment-6481609073
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd have to check to be certain but I don't think we can just substituteInPlace, I believe make.bash generates and then uses that file in the same step. I agree a source patch would probably be a good idea, it definitely isn't ideal to keep references to those, but I think I'd prefer to have upstream weigh in on what they think that would look like first. I do have a PoC patch FWIW but it needs some more refinement
