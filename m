From: "monosophie" <monosophie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway: coredump starting around mid Sept 2025
Date: Fri, 14 Nov 2025 11:52:45 +0000
Message-ID: <449198.c3532390371@nixpkgs.nixlore.dev>
In-Reply-To: <449198@nixpkgs.nixlore.dev>
References: <449198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449198#issuecomment-3532390371
X-GitHub-Login: monosophie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also not that deep into NixOS, but I think you can track the current progress here:
https://hydra.nixos.org/jobset/nixos/release-25.05

According to [the wiki][wiki-channel] in order for a merge to succeed two conditions are required:

- Particular jobset evaluation needs to be completely built ie. no more queued jobs, even if some jobs may fail
- Particular jobset evaluation's tested/unstable job needs to be built succesfully

So look at the Queued Jobs from a single evaluation and rn there are only two packages left. 

[wiki-channel]: https://nixos.wiki/wiki/Nix_channels
