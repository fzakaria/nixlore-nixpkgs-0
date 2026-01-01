From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bs-manager
Date: Thu, 01 Jan 2026 22:17:17 +0000
Message-ID: <476029.c3704174683@nixpkgs.nixlore.dev>
In-Reply-To: <476029@nixpkgs.nixlore.dev>
References: <476029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476029#issuecomment-3704174683
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading to nodejs_22 will solve the build failure. The actual fix requires upstream to update their lockfile using a `npm install` with Node.js 24 / npm 11.x
