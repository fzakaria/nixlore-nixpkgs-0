From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprland: remove git from buildInputs
Date: Wed, 14 Jan 2026 16:41:43 +0000
Message-ID: <480056.c3750469683@nixpkgs.nixlore.dev>
In-Reply-To: <480056@nixpkgs.nixlore.dev>
References: <480056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480056#issuecomment-3750469683
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is the "don't inherit lib functions" change necessary? Looks like unnecessary noise and has no place in this particular PR imo.

Well I wanted to cleanup the expression in general, because e.g the `concatLists` function isn't being used in the expression although it is inherited. I reverted that commit and added a function that just removes the unused `concatLists`.
