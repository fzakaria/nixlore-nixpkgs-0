From: "abhin4v" <abhin4v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.6.8 -> 4.7.2
Date: Fri, 21 Aug 2026 13:34:12 +0000
Message-ID: <554800.c5370445523@nixpkgs.nixlore.dev>
In-Reply-To: <554800@nixpkgs.nixlore.dev>
References: <554800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554800#issuecomment-5370445523
X-GitHub-Login: abhin4v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen I checked the [actual migration files](https://github.com/mastodon/mastodon/compare/v4.6.6...v4.7.0). I doubt they'll run under few minutes even for small instances. They migrate the accounts table that contains every account ever seen by an instance including the remote ones. My small instance of 15 users has over 300000 accounts. I estimate that the full migration to take tens of minutes, if not over an hour. I'll try to figure out a workaround if your call is to not change the service. Thanks.

Please note that the [release notes for 4.6.0](https://github.com/mastodon/mastodon/releases/tag/v4.6.0) do not mention long running migrations.
