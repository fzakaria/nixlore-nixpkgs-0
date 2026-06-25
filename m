From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-calendar: Crash assertion 'tz != NULL' failed. System does not seem to provide a timezone to GLib
Date: Thu, 25 Jun 2026 11:57:16 +0000
Message-ID: <474452.c4798951911@nixpkgs.nixlore.dev>
In-Reply-To: <474452@nixpkgs.nixlore.dev>
References: <474452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474452#issuecomment-4798951911
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround: Set `time.timeZone = "Etc/UTC";` (or [some other value](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones)).
