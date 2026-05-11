From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: reduce update time
Date: Mon, 11 May 2026 18:58:45 +0000
Message-ID: <518144.c4423883668@nixpkgs.nixlore.dev>
In-Reply-To: <518144@nixpkgs.nixlore.dev>
References: <518144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518144#issuecomment-4423883668
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These failures all seem to be existing or intermittent failures.  I did see an intermittent failure similar to:

https://github.com/dotnet/source-build/issues/4007

> "crossgen2" exited with code 139

in one of my local darwin builds, but I don't think that's new.  I'm trying to figure out the repro rate, but it seems very low.
