From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libeconf: enable checks
Date: Tue, 01 Dec 2026 09:35:23 +0000
Message-ID: <592512.c7306918665@nixpkgs.nixlore.dev>
In-Reply-To: <592512@nixpkgs.nixlore.dev>
References: <592512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592512#issuecomment-7306918665
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, disabled that test on musl for now. I built `pkgsMusl.libeconf` both to confirm the issue and the fix, seems to work now.
