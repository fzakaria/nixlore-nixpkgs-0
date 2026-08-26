From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl: Cross compile to MinGW and Cygwin
Date: Wed, 26 Aug 2026 21:06:52 +0000
Message-ID: <553016.c5431120626@nixpkgs.nixlore.dev>
In-Reply-To: <553016@nixpkgs.nixlore.dev>
References: <553016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553016#issuecomment-5431120626
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `configureFlags` here is an accumulated mess of avoiding mass rebuilds over the years. I am going to merge this now, and then immediately fix it up on `staging`.
