From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup: make substituteInPlace require actual files
Date: Fri, 29 Aug 2025 16:48:39 +0000
Message-ID: <430492.c3237643614@nixpkgs.nixlore.dev>
In-Reply-To: <430492@nixpkgs.nixlore.dev>
References: <430492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430492#issuecomment-3237643614
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther I am baffled at this PR having 0 rebuilds. It ought to rebuild everything, based on the file it changes.
