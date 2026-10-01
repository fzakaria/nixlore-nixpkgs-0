From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.statistics: 1.8.4 -> 2.1.1
Date: Thu, 01 Oct 2026 04:13:06 +0000
Message-ID: <558201.c5924592483@nixpkgs.nixlore.dev>
In-Reply-To: <558201@nixpkgs.nixlore.dev>
References: <558201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558201#issuecomment-5924592483
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [statistics](https://github.com/gnu-octave/statistics)' release notes (https://github.com/gnu-octave/statistics/releases/tag/release-2.0.0), this is a major release.

On the packaging side, this is important to note. 

> Requires datatypes 1.5.0 or newer, which changes how tables convert; see its release notes.
> 
> Requires Octave >= 11.1.0. pkg test statistics passes 20,700 of 20,700.
> 
> Standing notice, unchanged since 1.9.0. The nan and the tablicious packages are incompatible with this one.

I am putting together #568879, which handles the update for datatypes to 1.5.0.
