From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch-shebangs: optimize bash and add ANSI C implementation
Date: Tue, 03 Feb 2026 23:21:49 +0000
Message-ID: <482713.c3844335696@nixpkgs.nixlore.dev>
In-Reply-To: <482713@nixpkgs.nixlore.dev>
References: <482713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482713#issuecomment-3844335696
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @qweered, this is AI generated, isn't it? It has a certain Claude flavor. I'm asking because this isn't disclosed.

I agree that the patch shebang hook could have better performance and be much better tested. I share the @K900 judgement that using raw C std library calls is the wrong call.

What better could look like, maybe, is introducing a tool outside of Nixpkgs, with testing and documentation, which then fits into the Nixpkgs stdenv. `patchelf` looks like this, for instance. But it would take some doing, because of bootstrapping, and because of trust issues. The maintainer would have to prove themselves in judgement and longevity and responsiveness.

I'm loathe to make changes on a performance basis here.
