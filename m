From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {gpclient,gpauth}: add darwin support
Date: Wed, 15 Oct 2025 17:16:23 +0000
Message-ID: <452228.c3407487972@nixpkgs.nixlore.dev>
In-Reply-To: <452228@nixpkgs.nixlore.dev>
References: <452228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452228#issuecomment-3407487972
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how about
> 
> ```nix
> platforms = with lib.platforms; linux ++ drawin;
> ```

@yzx9 Great input. I recall that if the derivation builds fine on linux and darwin, the best practice was to remove the `platforms` attribute because that is the default if it is omitted. Has this changed? And do we have this best practice documented somewhere for people who forget such things easily like me😃?
