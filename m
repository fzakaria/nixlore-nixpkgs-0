From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man-db/groff: manpages rendering much slower after recent nixpkgs bump
Date: Mon, 27 Apr 2026 18:12:41 +0000
Message-ID: <513348.c4329396807@nixpkgs.nixlore.dev>
In-Reply-To: <513348@nixpkgs.nixlore.dev>
References: <513348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513348#issuecomment-4329396807
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada are you comfortable with including the following patch in you nixpkgs groff build? [fix-grotty-performance-regression.patch](https://github.com/user-attachments/files/27136537/fix-grotty-performance-regression.patch)

With it processing the `configuration.nix.5` manpage with groff 1.24.1 to 4.19 seconds compared to 3.49 seconds using groff 1.23.0, which seems to be an improvement from the current state.

If the patch works for you I'm happy to create the appropriate PR.
