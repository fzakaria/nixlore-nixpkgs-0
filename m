From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.elixir_1_20: init at 1.20.0-rc.1
Date: Tue, 13 Jan 2026 17:29:52 +0000
Message-ID: <478913.c3745554422@nixpkgs.nixlore.dev>
In-Reply-To: <478913@nixpkgs.nixlore.dev>
References: <478913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478913#issuecomment-3745554422
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped the elixir 1.18 maximum OTP fix. This is the published support compatibility, but we have some versions using this combination already. 😬 I'll revisit when bumping the default elixir to 1.19 in another PR.
