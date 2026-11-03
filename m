From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: 2.5.2 -> 2.5.10
Date: Tue, 03 Nov 2026 14:58:21 +0000
Message-ID: <567454.c6607146079@nixpkgs.nixlore.dev>
In-Reply-To: <567454@nixpkgs.nixlore.dev>
References: <567454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567454#issuecomment-6607146079
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One non-blocking nitpick, and a trivial merge conflict to resolve, then I think this is good to go.
> 
> **However** I think this probably counts as a breaking change, so should probably wait for the 26.11 branch-off to happen. #567567 has that scheduled for 23 November.

I don't think it is a breaking change, because the service name is internal implementation, the user should only use the provided interface `programs.clash-verge`
