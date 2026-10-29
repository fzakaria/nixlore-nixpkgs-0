From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iamb: install bundled themes
Date: Thu, 29 Oct 2026 13:16:53 +0000
Message-ID: <578820.c6497730465@nixpkgs.nixlore.dev>
In-Reply-To: <578820@nixpkgs.nixlore.dev>
References: <578820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578820#issuecomment-6497730465
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for opening this! I am using `iamb` on a frequent basis and came here to upstream it if it didn't exist yet :)

Changes seems solid on their own, build works on aarch64-darwin, as reported above.
The software itself also works: `iamb --version` reports `0.13.1`, new functionality ( `:message`, for example) is included and chatting itself continues to work.

On my machine `:theme` does not list the themes mentioned in the related [`iamb` PR](https://github.com/ulyssa/iamb/commit/c8881c8181c713d75baab793281ad025393a1785) though. They are present in the store, but tabbing `theme` only auto-completes `default`, so they are not picked up by `iamb`. If that is the intention, then something is amiss :)

One nitpick from my side: I'd squash this to 1 commit, since pre-packaging the `themes` is related to the [0.13.1 version bump](https://github.com/ulyssa/iamb/commits/v0.13.1/PACKAGING.md). 

@meain might or might not agree :)
