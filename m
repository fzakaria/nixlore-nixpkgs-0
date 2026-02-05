From: "ethnt" <ethnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Thu, 05 Feb 2026 01:39:28 +0000
Message-ID: <486972.c3850605323@nixpkgs.nixlore.dev>
In-Reply-To: <486972@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#issuecomment-3850605323
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth Is the install hook dependent on the `bin` property in `package.json` to decide what command to wrap? Without adding flags with `makeWrapperArgs` (or with `[ "--add-flags $out/lib/node_modules/tracear/apps/server/dist/index.js" ]`), it's not producing a wrapped script at all.
