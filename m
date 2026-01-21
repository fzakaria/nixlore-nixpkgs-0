From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-lite: 2.13.0 -> 2.20.0, switch build to cmake
Date: Wed, 21 Jan 2026 13:36:05 +0000
Message-ID: <463497.c3778175516@nixpkgs.nixlore.dev>
In-Reply-To: <463497@nixpkgs.nixlore.dev>
References: <463497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463497#issuecomment-3778175516
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Has someone a brilliant idea how to manage this better?
> 
> We should at least have a script that generates a JSON file with those additional sources.

What would the benefit of putting the additional sources in a JSON file be?

Is the script an update-script which updates all of those sources automatically?
We think that won't help, because the versions of those additional sources are basically, and need to be, hand-picked from the `tensorflow-lite` Makefiles.

I'll have more time for this PR again in February.
