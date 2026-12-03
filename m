From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust/hooks: remap build dir to /build on Darwin
Date: Thu, 03 Dec 2026 22:53:40 +0000
Message-ID: <561970.c7394830430@nixpkgs.nixlore.dev>
In-Reply-To: <561970@nixpkgs.nixlore.dev>
References: <561970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561970#issuecomment-7394830430
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im with winter here, i think this is the wrong shape of approach. cargo 1.101 will have a trim-paths option in the profile, and i think that's (along with rustc's new remap scope features) a much better fit for what we're going for here. we should do that on all platforms instead. i plan to prototype that once the release is out.
