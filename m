From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breitbandmessung: unable to allow submitting the location
Date: Wed, 12 Aug 2026 12:41:32 +0000
Message-ID: <544118.c5266942260@nixpkgs.nixlore.dev>
In-Reply-To: <544118@nixpkgs.nixlore.dev>
References: <544118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544118#issuecomment-5266942260
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could replicate the steps from your video and observed the same result.

Strangely, this seems to be the intended behavior :flushed:

When you click "yes" in the "share location" popup, you are expected to scan the qr-code on the next screen with your phone and confirm your location with it. Only after confirming your location with the app will the actual test start.

The wording in the desktop app is a bit misleading, by saying "after verifying, your location will be shared with the next measurement", but you can't start the next measurement until the location is verified. And sending the user in circles when pressing next isn't helping.

So the solution is to either verify the location or choose "no" (or "ask") to get to the measurement.
