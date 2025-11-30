From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] io: fix build for cmake4
Date: Sun, 30 Nov 2025 11:41:39 +0000
Message-ID: <466335.c3592481153@nixpkgs.nixlore.dev>
In-Reply-To: <466335@nixpkgs.nixlore.dev>
References: <466335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466335#issuecomment-3592481153
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, I thought CMake version 3.10 was the minimum required, my bad :sweat_smile: 

upstream's latest release is from may 2019, we can try and backport that commit (bb5fa48) or update to an unstable version, but I think @7c6f434c can maybe weigh in on that decision as the maintainer
