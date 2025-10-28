From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter324: drop
Date: Tue, 28 Oct 2025 23:12:26 +0000
Message-ID: <456062.c3458920085@nixpkgs.nixlore.dev>
In-Reply-To: <456062@nixpkgs.nixlore.dev>
References: <456062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456062#issuecomment-3458920085
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Older ente-auth users may get the same "no warnings and logins gone" scenario, but new ente-auth users should get a "session expired" popup, log in again, and use the app smoothly. To fix it without errors the first thing I did is delete the data directory and log in again, but I imagine logging out and logging in from the app works as well. After logging in, all the logins should be downloaded from the server, so there shouldn't be any real data loss, just an inconvenience for the user.

If dropping flutter324 is not too high of a priority, I'd say this is a blocker.
