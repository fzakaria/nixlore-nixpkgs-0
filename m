From: "tremby" <tremby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: freecad
Date: Thu, 23 Jul 2026 20:16:48 +0000
Message-ID: <544931.c5062957467@nixpkgs.nixlore.dev>
In-Reply-To: <544931@nixpkgs.nixlore.dev>
References: <544931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544931#issuecomment-5062957467
X-GitHub-Login: tremby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same and I think it's due to its dependency vtk failing to build, which has been reported separately at #544811
