From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] immich: 1.140.1 -> 1.142.0
Date: Tue, 23 Sep 2025 10:52:19 +0000
Message-ID: <442486.c3323484690@nixpkgs.nixlore.dev>
In-Reply-To: <442486@nixpkgs.nixlore.dev>
References: <442486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442486#issuecomment-3323484690
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda The mobile app has compatibility issues when connecting to older versions of the server. Given that most people have app auto-update enabled on their phones (it's the default for the Play Store and I believe it's also the case for Apple's App Store), this could cause issues.

Upstream has highlighted this in the latest release notes, for example:

From [1.143.0](https://github.com/immich-app/immich/releases/tag/v1.143.0):
> If you're still experiencing issues with remote assets or albums not showing up on the mobile app, please ensure that your server is updated to the latest version. If you are still having issues, try logging out and back in.

From [1.142.1](https://github.com/immich-app/immich/releases/tag/v1.142.1):
> For the new timeline to pull the correct information, please consider updating your server to the latest version. We have seen reports that the timeline isn't working because it was connecting to an older version of the server

PS: I don't mind helping with this backport, just let me know the preferred approach regarding vips and I'll open a PR.
