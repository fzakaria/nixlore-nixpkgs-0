From: "preprocessor" <preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-awesome: use installFonts
Date: Sun, 06 Sep 2026 20:52:59 +0000
Message-ID: <560619.c5562099446@nixpkgs.nixlore.dev>
In-Reply-To: <560619@nixpkgs.nixlore.dev>
References: <560619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560619#issuecomment-5562099446
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why cd fonts could be failing ? 

The src for font-awesome_4 store the fonts in "fonts", the others store them in "otfs", and if there are other fonts of the same name the hook will fail.

>Honestly, I don't really like this kind of bash constructions.

I agree and inspecting further I think I should have used `sourceRoot`

I've pushed the changes to fix this
