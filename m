From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vdirsyncer: 0.20.0 -> 0.21.0
Date: Wed, 07 Oct 2026 12:53:33 +0000
Message-ID: <571238.c6038329256@nixpkgs.nixlore.dev>
In-Reply-To: <571238@nixpkgs.nixlore.dev>
References: <571238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571238#issuecomment-6038329256
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tested it by hand with the build from this PR (with the `google` optional dependencies), against my Google calendars:

- `vdirsyncer sync` syncs both collections without errors.
- After creating an event in Google Calendar, the next `sync` copied it to the local storage and `khal list` showed it.
- After deleting it in Google, the next `sync` removed it locally and it was gone from `khal`.

(English is not my first language; Claude helped me translate this.)
