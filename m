From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang_26, elixir_1_15, elixir_1_16: remove as EOL
Date: Tue, 07 Apr 2026 14:57:36 +0000
Message-ID: <505827.c4199952119@nixpkgs.nixlore.dev>
In-Reply-To: <505827@nixpkgs.nixlore.dev>
References: <505827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505827#issuecomment-4199952119
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does indeed seem to break pleroma. I haven't dug into the fix, but I'm hoping one of the maintainers requested for review can chime in or assist. It seems pleroma may still indeed only be shipping with OTP 26, but that's...less than ideal given the timeline here. edit: They are testing with OTP 27 and elixir 1.18 now, but this was added after the last release. https://ci.pleroma.com/repos/1/pipeline/157/16

I didn't run the akkoma tests in the review, as they have long failed in the nixpkgs-review env, but they did build on this branch for me locally.
