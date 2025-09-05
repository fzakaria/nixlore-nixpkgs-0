From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Prevent accidentally removing attrs without alias
Date: Fri, 05 Sep 2025 19:50:00 +0000
Message-ID: <440457.c3259569547@nixpkgs.nixlore.dev>
In-Reply-To: <440457@nixpkgs.nixlore.dev>
References: <440457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440457#issuecomment-3259569547
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no such thing as a neutral job result from within a running job. It can only fail or succeed. To get non-blocking feedback, this would have to be added to the review comments that are posted from time-to-time. Alternatively, it might be possible to give this feedback via annotations.

I do wonder whether this might be best implemented in nixpkgs-vet.
