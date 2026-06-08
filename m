From: "ColorfulRhino" <ColorfulRhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nodejs 20 EOL
Date: Mon, 08 Jun 2026 08:05:32 +0000
Message-ID: <515284.c4646606857@nixpkgs.nixlore.dev>
In-Reply-To: <515284@nixpkgs.nixlore.dev>
References: <515284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515284#issuecomment-4646606857
X-GitHub-Login: ColorfulRhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed the above mentioned error building dependency-track with Node >=22.

The fix is included in dependency-track v5.0.0: https://github.com/DependencyTrack/frontend/pull/1561

I have also backported this to the 4.14.x branch: https://github.com/DependencyTrack/frontend/pull/1575 We need to wait for the release of 4.14.3 though.

Since the [v5 upgrade guide](https://github.com/DependencyTrack/frontend/releases/tag/5.0.0) recommends to be on >=v4.14.2 and the current version in nixpkgs is only v4.14.1, we might need to give people the time to upgrade to v4.14.3 and then to v5. This is another topic though.
