From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Unifying feature flag conventions in nixpkgs (enableXXX vs withXXX vs XXXSupport)
Date: Sat, 18 Oct 2025 22:12:51 +0000
Message-ID: <452987.c3418873249@nixpkgs.nixlore.dev>
In-Reply-To: <452987@nixpkgs.nixlore.dev>
References: <452987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452987#issuecomment-3418873249
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- RE: `withXXXX`
  
  cf. https://github.com/NixOS/nixpkgs/pull/296769, as well as discussions in https://github.com/NixOS/nixpkgs/issues/273815#issuecomment-3316218327 and https://github.com/NixOS/nixpkgs/pull/444420#discussion_r2366340880
- RE: `{cuda,rocm}{Support,Capabilities}`

  IMO belong in `hostPlatform` (and, thus, `{localS,crossS,s}ystem`) instead of `config`


CC @NixOS/rocm too
