From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package groff does not include pdfroff
Date: Fri, 07 Aug 2026 11:22:03 +0000
Message-ID: <461558.c5216391718@nixpkgs.nixlore.dev>
In-Reply-To: <461558@nixpkgs.nixlore.dev>
References: <461558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461558#issuecomment-5216391718
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no issue here, upstream dropped pdfroff/pdfmark - https://cgit.git.savannah.gnu.org/cgit/groff.git/commit/?id=b58576c18b8f696e5a7fb62722caad37c92a6752

It's now a separate project at https://savannah.nongnu.org/projects/groff-pdfmark/, you can package that if you want to use it.
We don't do package request issues anymore, so send a PR only.
