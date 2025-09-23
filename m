From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-cache-cpp: 1.0.7 -> 1.0.9
Date: Tue, 23 Sep 2025 07:51:38 +0000
Message-ID: <444664.c3322821802@nixpkgs.nixlore.dev>
In-Reply-To: <444664@nixpkgs.nixlore.dev>
References: <444664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444664#issuecomment-3322821802
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
>   ✅ 13 packages built:
>
> * lomiri.lomiri
> * lomiri.lomiri-camera-app
> * lomiri.lomiri-filemanager-app
> * lomiri.lomiri-gallery-app
> * lomiri.lomiri-music-app
> * lomiri.lomiri-session
> * lomiri.lomiri-thumbnailer
> * lomiri.lomiri-thumbnailer.dev
> * lomiri.lomiri-thumbnailer.doc
> * lomiri.teleports
> * persistent-cache-cpp
> * persistent-cache-cpp.dev
> * persistent-cache-cpp.do
>
>

I'll go ahead and merge, since I've run them before submitting, but JSYK: Alot of these reverse dependencies have `passthru.tests` to verify their functionality after any change. `nixpkgs-review` (currently) does not automatically run such tests for you due to eval time & memory consumption concerns, and does not indicate that that's the case.

If you have the time & resources, then manually checking for & running `.passthru.tests` of built packages, and indicating that you've done so with a quick comment, would be greatly appreciated. The more assurance that things don't break, the better :heart:.
