From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 1.25.1 -> 1.26.0
Date: Tue, 30 Jun 2026 15:41:57 +0000
Message-ID: <536745.c4845342879@nixpkgs.nixlore.dev>
In-Reply-To: <536745@nixpkgs.nixlore.dev>
References: <536745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536745#issuecomment-4845342879
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review left out these log lines at before the ones posted above:
```
> [TRACE] - (starship::utils): Trying to read from "/build/.home/.config/starship.toml"
> [DEBUG] - (starship::utils): Error reading file: Err(Os { code: 2, kind: NotFound, message: "No such file or directory" })
> [DEBUG] - (starship::config): Unable to read config file content: No such file or directory (os error 2)
> [TRACE] - (starship::context): Received completed pipestatus of None
> [DEBUG] - (starship::config): Config found for "time": Some(Table({"disabled": Boolean(false), "time_format": String("%Q"), "utc_time_offset": String("America/New_York")}))
```
