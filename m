From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang_26, elixir_1_15, elixir_1_16: remove as EOL
Date: Tue, 07 Apr 2026 16:50:16 +0000
Message-ID: <505827.c4200753388@nixpkgs.nixlore.dev>
In-Reply-To: <505827@nixpkgs.nixlore.dev>
References: <505827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505827#issuecomment-4200753388
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, this should be compatible according to their docs: https://git.pleroma.social/pleroma/pleroma/src/tag/v2.10.0/docs/installation/generic_dependencies.include#L4-L5

But I'm not sure how, as maybe is now a reserved word as of OTP 27

https://www.erlang.org/blog/highlights-otp-27/#no-need-to-enable-feature-maybe
https://github.com/mochi/mochiweb/blob/v2.18.0/src/mochiweb_multipart.erl#L244
https://github.com/mochi/mochiweb/pull/262
