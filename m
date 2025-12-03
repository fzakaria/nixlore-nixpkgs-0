From: "sghng" <sghng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Wed, 03 Dec 2025 05:11:39 +0000
Message-ID: <467150.c3605116329@nixpkgs.nixlore.dev>
In-Reply-To: <467150@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#issuecomment-3605116329
X-GitHub-Login: sghng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@HHR2020 I have a feeling that it's because we didn't do the inclusion of lock file in the appropriate way. The whole point of Nix is about reproducibility, there's no way that CI is "stricter" (everything should be strict).

Maybe you should do search for examples on how other packages are doing this kind of patching/additional file inclusion? I LLM gave me some hints but I'm not sure if they are valid.
