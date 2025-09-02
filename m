From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: itch-dl
Date: Tue, 02 Sep 2025 03:21:35 +0000
Message-ID: <439400.c3243657683@nixpkgs.nixlore.dev>
In-Reply-To: <439400@nixpkgs.nixlore.dev>
References: <439400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439400#issuecomment-3243657683
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it appears that removing the requirement for lxml to be < 6 fixes this. not sure if it breaks itch-dl yet.
