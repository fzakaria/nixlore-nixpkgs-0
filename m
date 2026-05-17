From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: blurry when used with native resolution
Date: Sun, 17 May 2026 15:21:34 +0000
Message-ID: <521103.c4471195659@nixpkgs.nixlore.dev>
In-Reply-To: <521103@nixpkgs.nixlore.dev>
References: <521103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521103#issuecomment-4471195659
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what we should do on nixpkgs' side, it would be better if it was fixed upstream, but there isn't much activity upstream concerning this issue.

I agree. The person who sent that PR said that there's another one that fixes crashes when Steam popups happen within Gamescope which is more important and that one is *also* not merged. I think that supporting non-SteamOS environments is not a priority for the project. We should assume that anything not for SteamOS will not be merged.

I am not sure how to get Valve to change priorities. Absent that, the only proper solution is a fork. I don't want to maintain one, though. Maybe a distribution like CachyOS will attempt it like they have with Proton.
