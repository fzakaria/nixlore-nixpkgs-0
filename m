From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parted: 3.6 -> 3.7
Date: Tue, 14 Apr 2026 10:19:36 +0000
Message-ID: <509452.c4243130077@nixpkgs.nixlore.dev>
In-Reply-To: <509452@nixpkgs.nixlore.dev>
References: <509452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509452#issuecomment-4243130077
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> > Why is `pkg-config` added? I suggest to document that in the commit message (but for me, can also be merged without this).
> 
> I’m unsure why exactly builds only started failing due to pkg-config missing in this version. It should be because of [this line (503)](https://cgit.git.savannah.gnu.org/cgit/parted.git/tree/configure.ac#n503), but that didn’t change in the update. It definitely fails without it, though.

Umm, in that case, I would just document that in the commit message (but again, this is certainly a non-blocking suggestion only).
