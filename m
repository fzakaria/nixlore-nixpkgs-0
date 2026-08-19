From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pokemmo-installer: broken / outdated
Date: Wed, 19 Aug 2026 16:37:04 +0000
Message-ID: <554057.c5345124294@nixpkgs.nixlore.dev>
In-Reply-To: <554057@nixpkgs.nixlore.dev>
References: <554057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554057#issuecomment-5345124294
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah looking into it more, I think we're going to have to use `buildFHSEnv`.

I was hoping a jar file would just be embedded in the ELF file that we could extract with `unzip ./main/bin/linux/x64/PokeMMO` or run directly with `java ./main/bin/linux/x64/PokeMMO`, but it looks like that's not the case.
