From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tango-database: 5.29 -> 5.31
Date: Thu, 03 Sep 2026 18:57:56 +0000
Message-ID: <534433.c5530638759@nixpkgs.nixlore.dev>
In-Reply-To: <534433@nixpkgs.nixlore.dev>
References: <534433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534433#issuecomment-5530638759
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news: the migration script got fixed.
Bad news: there's another large regression with tango-database 5.30+: https://gitlab.com/tango-controls/TangoDatabase/-/work_items/153
My plan is to split out a tango-database-529 package, and update the main one to 5.31 (might be by merging this PR).
I'll do this soon.
