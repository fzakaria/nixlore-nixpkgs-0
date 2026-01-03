From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thelounge: unbreak sqlite
Date: Sat, 03 Jan 2026 23:34:26 +0000
Message-ID: <476732.r3624597441@nixpkgs.nixlore.dev>
In-Reply-To: <476732@nixpkgs.nixlore.dev>
References: <476732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476732#pullrequestreview-3624597441
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point, let’s please add a test for SQLite functionality — even a simple grep for SQLite loading successfully is OK. (Maybe by seeing if the database was created.)

I’m going to block on this as this change has been affecting users for ~months, so I’m confident in blocking on a test to avoid further regressions. (cc @Tom-Hubrecht)
