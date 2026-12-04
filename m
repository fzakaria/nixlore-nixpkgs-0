From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chuckya: 0-unstable-2026-11-19 -> 0-unstable-2026-12-07
Date: Fri, 04 Dec 2026 09:09:48 +0000
Message-ID: <597046.c7406931190@nixpkgs.nixlore.dev>
In-Reply-To: <597046@nixpkgs.nixlore.dev>
References: <597046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597046#issuecomment-7406931190
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'd rather wait for the mastodon update in #593697 to get merged, so we don't need all this additional complexity here and immediately have to do another PR after #593697 is merged.

> The ruby version has been pinned by upstream to an exact version.
> Thus, this PR upgrades ruby 3.4 -> 4.0.10 (pinned by upstream chuckya/mastodon)
> Ruby 4.0.10 is the current ruby_4_0 in nixpkgs. Just using ruby_4_0 could also work, but would be an unsupported configuration.

IMO we should just use whatever compatible version is already available in nixpkgs (as long as it doesn't cause any problems) to avoid pinning an outdated or even vulnerable ruby version here. #593697 doesn't do this either nor could I find any indication in the upstream changelog that this exact ruby version is now required.

> If this gets merged, an open question would be what to do with chuckya on 26.11
> I suggest adding the vulnerability to knownVulnerabilities

Yup, just mark it as insecure
