From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sun, 16 Nov 2025 21:27:42 +0000
Message-ID: <459868.c3539381610@nixpkgs.nixlore.dev>
In-Reply-To: <459868@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#issuecomment-3539381610
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main executable should still be `baballonia`, not `Baballonia.Desktop`. I am not able to reproduce this error when using the main program, how are you executing this?

You removed the `mv` command that renames the executable in your last commit, probably on accident ^^

> As for the .so files found in $out/bin, that's odd, I'm not sure why they are placed there. What step should I go about moving them such that the application can still launch?

Not sure either. I think you should be able to move them in `preFixup` and the fixup script might take care of adjusting the linking of the executables
