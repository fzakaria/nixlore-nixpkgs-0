From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] by-name packagesets proof of concept
Date: Sat, 24 Jan 2026 10:20:55 +0000
Message-ID: <483128.c3794416685@nixpkgs.nixlore.dev>
In-Reply-To: <483128@nixpkgs.nixlore.dev>
References: <483128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483128#issuecomment-3794416685
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I very much agree. I also feel like `pkgs/sets` gives a clearer place to put additional files used to maintain/manage a set that apply to the whole group. This structure as exists in the PR doesn't really have a way to express that, which seems counterintuitive as well.
