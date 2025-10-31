From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Fri, 31 Oct 2025 09:56:40 +0000
Message-ID: <448763.c3472226325@nixpkgs.nixlore.dev>
In-Reply-To: <448763@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#issuecomment-3472226325
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the eval warning which you newly caused could be a hint, I don't know.

> evaluation warning: getExe: Package "gitlab-container-registry-4.29.0" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".


Also /cc `nixosTests.gitlab.meta.maintainers`: @globin @yayayayaka
