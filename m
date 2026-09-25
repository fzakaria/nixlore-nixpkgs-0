From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gdbHostCpuOnly
Date: Fri, 25 Sep 2026 06:42:52 +0000
Message-ID: <467130.c5828108918@nixpkgs.nixlore.dev>
In-Reply-To: <467130@nixpkgs.nixlore.dev>
References: <467130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467130#issuecomment-5828108918
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shot in the dark: I think we've seen cases in the past where the `pyc` timestamps were cleaned in one phase (`fixup`?) but additional `pyc`'s were generated in a later phase (`installCheck`?) - would be good to check in what phase these `pyc`'s appear
