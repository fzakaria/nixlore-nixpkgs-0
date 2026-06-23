From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tango-database: 5.29 -> 5.31
Date: Tue, 23 Jun 2026 12:38:46 +0000
Message-ID: <534433.c4779267356@nixpkgs.nixlore.dev>
In-Reply-To: <534433@nixpkgs.nixlore.dev>
References: <534433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534433#issuecomment-4779267356
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Note to anyone using this: You'll need to run `update_db_from_5.24_to_5.30.sql` manually, see  https://gitlab.com/tango-controls/TangoDatabase/-/blob/Database-Release-5.30/README.md .~~

~~Otherwise looks correct, going to check a few things, and then merge.~~

It turns out the migration script is incorrect: https://gitlab.com/tango-controls/TangoDatabase/-/merge_requests/173

Let's wait before merging this.
