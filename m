From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: satisfactorymodmanager
Date: Fri, 05 Sep 2025 22:15:29 +0000
Message-ID: <437439.c3259900804@nixpkgs.nixlore.dev>
In-Reply-To: <437439@nixpkgs.nixlore.dev>
References: <437439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437439#issuecomment-3259900804
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you are right. Cherry-picking https://github.com/NixOS/nixpkgs/commit/a546a8e027ffb1b4edbcbcfd92ec7f9c2ab12e18 onto https://github.com/NixOS/nixpkgs/commit/20075955deac2583bb12f07151c2df830ef346b4 does break the package. The build on https://github.com/NixOS/nixpkgs/commit/a546a8e027ffb1b4edbcbcfd92ec7f9c2ab12e18 does not pass, because pipewire is broken there
