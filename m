From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] getdp: 3.6.0 -> 3.6.0-unstable-2025-10-25, gmsh: 4.14.0 -> 4.15.0, adopt
Date: Tue, 04 Nov 2025 21:26:47 +0000
Message-ID: <458308.c3488072110@nixpkgs.nixlore.dev>
In-Reply-To: <458308@nixpkgs.nixlore.dev>
References: <458308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458308#issuecomment-3488072110
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getdp is a general finite element solver, it is the downstream package of petsc which i currently maintain. So i keep an eye for it but i don't use it. 4.0 is the dev version and still under develop, i think it's better we use the stable version 3.5 for scientifical software (require cmake minimal version substitution).

Also, i suggest mark it broken so anyone really care for it can adopt this package. If no one adopt it i will fix it when 4.0 is released.
