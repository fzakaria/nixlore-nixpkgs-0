From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] maintainers: add composable affiliation metadata ("functional identities")
Date: Thu, 01 Oct 2026 08:37:41 +0000
Message-ID: <568731.c5927823697@nixpkgs.nixlore.dev>
In-Reply-To: <568731@nixpkgs.nixlore.dev>
References: <568731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568731#issuecomment-5927823697
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Yes, I still need to decide on a solution on this. For now this is a draft demonstrating general feasibility and how this idea might look in practice.

I am open for ideas. I did not immediately introduce a thin shim layer file with the wrapping code, because this changes the call entry path for working with maintainers. But likely there are not many immediate consumers *by path* except for the maintainers/scripts/ which we can just adapt in the PR as well.
